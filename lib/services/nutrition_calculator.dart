import 'dart:math' as math;

enum Sex {
  male('Male'),
  female('Female');

  const Sex(this.label);

  final String label;
}

enum ActivityLevel {
  sedentary('Sedentary', 1.2),
  light('Light', 1.375),
  moderate('Moderate', 1.55),
  active('Active', 1.725),
  veryActive('Very active', 1.9);

  const ActivityLevel(this.label, this.factor);

  final String label;
  final double factor;
}

enum Goal {
  lose('Lose'),
  maintain('Maintain'),
  gain('Gain');

  const Goal(this.label);

  final String label;
}

class NutritionInput {
  const NutritionInput({
    required this.sex,
    required this.ageYears,
    required this.heightCm,
    required this.weightKg,
    required this.activity,
    required this.goal,
  });

  final Sex sex;
  final int ageYears;
  final double heightCm;
  final double weightKg;
  final ActivityLevel activity;
  final Goal goal;
}

class NutritionTargets {
  const NutritionTargets({
    required this.bmr,
    required this.tdee,
    required this.kcal,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
    required this.belowBmr,
  });

  final double bmr;
  final double tdee;
  final int kcal;
  final int proteinG;
  final int carbsG;
  final int fatG;
  final bool belowBmr;
}

class ScaledAmount {
  const ScaledAmount({
    required this.kcal,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
  });

  final double kcal;
  final double proteinG;
  final double carbsG;
  final double fatG;
}

/// Share of TDEE cut for [Goal.lose] (~0.5–1 % body weight a week).
const loseDeficit = 0.2;

/// Largest daily cut for [Goal.lose], about 1 kg of fat a week.
const maxLoseDeficitKcal = 1000;

NutritionTargets calculateTargets(NutritionInput input) {
  final bmr = _bmr(input);
  final tdee = bmr * input.activity.factor;
  // A flat -500 barely dents a 4,000 kcal TDEE; scale the cut instead.
  final adjustment = switch (input.goal) {
    Goal.lose => -math.min(tdee * loseDeficit, maxLoseDeficitKcal),
    Goal.maintain => 0,
    Goal.gain => 300,
  };
  final kcal = (tdee + adjustment).round();
  final proteinG = (1.8 * input.weightKg).round();
  final fatG = ((kcal * 0.25) / 9).round();
  final carbsG = ((kcal - (proteinG * 4) - (fatG * 9)) / 4).round();
  return NutritionTargets(
    bmr: bmr,
    tdee: tdee,
    kcal: kcal,
    proteinG: proteinG,
    carbsG: carbsG,
    fatG: fatG,
    belowBmr: kcal < bmr.round(),
  );
}

ScaledAmount amountForGrams({
  required double grams,
  required double kcalPer100g,
  required double proteinPer100g,
  required double carbsPer100g,
  required double fatPer100g,
}) {
  final factor = grams / 100;
  return ScaledAmount(
    kcal: kcalPer100g * factor,
    proteinG: proteinPer100g * factor,
    carbsG: carbsPer100g * factor,
    fatG: fatPer100g * factor,
  );
}

/// Inverse of [amountForGrams]: one serving's totals as per-100 g values,
/// for custom foods entered as "1 plate = 350 g, 520 kcal".
ScaledAmount per100gFromServing({
  required double grams,
  required double kcal,
  required double proteinG,
  required double carbsG,
  required double fatG,
}) {
  assert(grams > 0, 'a serving needs a weight');
  final factor = 100 / grams;
  return ScaledAmount(
    kcal: kcal * factor,
    proteinG: proteinG * factor,
    carbsG: carbsG * factor,
    fatG: fatG * factor,
  );
}

double _bmr(NutritionInput input) => bmrFor(
  sex: input.sex,
  ageYears: input.ageYears,
  heightCm: input.heightCm,
  weightKg: input.weightKg,
);

/// Mifflin–St Jeor.
double bmrFor({
  required Sex sex,
  required int ageYears,
  required double heightCm,
  required double weightKg,
}) {
  final base = (10 * weightKg) + (6.25 * heightCm) - (5 * ageYears);
  return switch (sex) {
    Sex.male => base + 5,
    Sex.female => base - 161,
  };
}

/// Finished days of low intake before Today shows the floor warning.
const lowIntakeDays = 3;

/// True when each of the last [days] finished days was logged and under
/// [bmr]. [recentDaysKcal] starts at yesterday; null means nothing logged,
/// which never counts as under (an unlogged day is not a low day).
bool underBmrStreak(
  List<double?> recentDaysKcal,
  double bmr, {
  int days = lowIntakeDays,
}) {
  if (recentDaysKcal.length < days) {
    return false;
  }
  return recentDaysKcal.take(days).every((kcal) => kcal != null && kcal < bmr);
}

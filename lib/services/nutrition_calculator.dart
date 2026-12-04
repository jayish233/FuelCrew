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

NutritionTargets calculateTargets(NutritionInput input) {
  final bmr = _bmr(input);
  final tdee = bmr * input.activity.factor;
  final adjustment = switch (input.goal) {
    Goal.lose => -500,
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

double _bmr(NutritionInput input) {
  final base =
      (10 * input.weightKg) + (6.25 * input.heightCm) - (5 * input.ageYears);
  return switch (input.sex) {
    Sex.male => base + 5,
    Sex.female => base - 161,
  };
}

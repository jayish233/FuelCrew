import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';

void main() {
  test('Mifflin-St Jeor male moderate cut', () {
    final targets = calculateTargets(
      const NutritionInput(
        sex: Sex.male,
        ageYears: 30,
        heightCm: 180,
        weightKg: 80,
        activity: ActivityLevel.moderate,
        goal: Goal.lose,
      ),
    );

    expect(targets.bmr, 1780);
    expect(targets.tdee, 2759);
    expect(targets.kcal, 2207);
    expect(targets.proteinG, 144);
    expect(targets.fatG, 61);
    expect(targets.carbsG, 271);
    expect(targets.belowBmr, isFalse);
  });

  test('lose cuts 20% of TDEE, at most 1000 kcal, never a flat 500', () {
    NutritionTargets lose(double weightKg, ActivityLevel activity) =>
        calculateTargets(
          NutritionInput(
            sex: Sex.male,
            ageYears: 25,
            heightCm: 185,
            weightKg: weightKg,
            activity: activity,
            goal: Goal.lose,
          ),
        );

    // Heavy and very active: TDEE ~4059 used to give ~3559 to "lose".
    final big = lose(110, ActivityLevel.veryActive);
    expect(big.tdee, closeTo(4058.9, 0.1));
    expect(big.kcal, 3247);

    // Huge TDEE hits the 1000 kcal cap.
    final huge = lose(200, ActivityLevel.veryActive);
    expect(huge.kcal, (huge.tdee - 1000).round());
  });

  test('female BMR uses the -161 constant', () {
    final targets = calculateTargets(
      const NutritionInput(
        sex: Sex.female,
        ageYears: 30,
        heightCm: 165,
        weightKg: 60,
        activity: ActivityLevel.sedentary,
        goal: Goal.maintain,
      ),
    );

    expect(targets.bmr, closeTo(1320.25, 0.001));
    expect(targets.kcal, 1584);
  });

  test('serving scale matches the paneer preview', () {
    final amount = amountForGrams(
      grams: 150,
      kcalPer100g: 260,
      proteinPer100g: 14,
      carbsPer100g: 5,
      fatPer100g: 18,
    );

    expect(amount.kcal, 390);
    expect(amount.proteinG, 21);
    expect(amount.carbsG, 7.5);
    expect(amount.fatG, 27);
  });

  test('bmrFor matches the targets BMR', () {
    const input = NutritionInput(
      sex: Sex.male,
      ageYears: 25,
      heightCm: 175,
      weightKg: 74.6,
      activity: ActivityLevel.light,
      goal: Goal.lose,
    );
    expect(
      bmrFor(sex: Sex.male, ageYears: 25, heightCm: 175, weightKg: 74.6),
      calculateTargets(input).bmr,
    );
    expect(
      bmrFor(sex: Sex.female, ageYears: 30, heightCm: 162, weightKg: 58.5),
      closeTo(1286.5, 0.01),
    );
  });

  group('underBmrStreak', () {
    const bmr = 1700.0;
    test('three logged days under BMR warns', () {
      expect(underBmrStreak([1200, 1500, 1699], bmr), isTrue);
    });
    test('an unlogged day breaks it', () {
      expect(underBmrStreak([1200, null, 1100], bmr), isFalse);
    });
    test('one day at or over BMR breaks it', () {
      expect(underBmrStreak([1200, 1700, 1100], bmr), isFalse);
    });
    test('fewer than three days never warns', () {
      expect(underBmrStreak([1200, 1100], bmr), isFalse);
      expect(underBmrStreak([], bmr), isFalse);
    });
    test('only the last three days count', () {
      expect(underBmrStreak([1200, 1100, 1000, 2500], bmr), isTrue);
    });
  });

  test('per100gFromServing undoes amountForGrams', () {
    final per100 = per100gFromServing(
      grams: 350,
      kcal: 525,
      proteinG: 17.5,
      carbsG: 87.5,
      fatG: 10.5,
    );
    expect(per100.kcal, closeTo(150, 1e-9));
    expect(per100.proteinG, closeTo(5, 1e-9));
    final back = amountForGrams(
      grams: 350,
      kcalPer100g: per100.kcal,
      proteinPer100g: per100.proteinG,
      carbsPer100g: per100.carbsG,
      fatPer100g: per100.fatG,
    );
    expect(back.kcal, closeTo(525, 1e-9));
    expect(back.fatG, closeTo(10.5, 1e-9));
  });
}

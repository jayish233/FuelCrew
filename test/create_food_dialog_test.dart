import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/app/theme/app_theme.dart';
import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:fuelcrew/features/food/presentation/create_food_dialog.dart';

void main() {
  const koshari = FoodItem(
    id: 'f1',
    name: 'Koshari',
    kcalPer100g: 150,
    proteinPer100g: 5,
    carbsPer100g: 25,
    fatPer100g: 3,
    source: 'custom',
    mine: true,
    servings: [ServingOption(label: '1 plate', grams: 350)],
  );

  /// Opens [dialog]; the returned list receives what it pops.
  Future<List<FoodFormResult?>> open(WidgetTester tester, Widget dialog) async {
    final popped = <FoodFormResult?>[];
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(useNetworkFonts: false),
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => popped.add(
              await showDialog<FoodFormResult>(
                context: context,
                builder: (_) => dialog,
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return popped;
  }

  testWidgets('create: per-serving entry is stored per 100 g', (tester) async {
    final popped = await open(tester, const CreateFoodDialog(name: 'Ful'));
    expect(find.text('Delete'), findsNothing);
    await tester.enterText(find.widgetWithText(TextField, 'Grams'), '200');
    await tester.enterText(find.widgetWithText(TextField, 'kcal'), '300');
    await tester.enterText(find.widgetWithText(TextField, 'Protein g'), '16');
    await tester.tap(find.text('Save food'));
    await tester.pumpAndSettle();

    final food = popped.single!.food;
    expect(popped.single!.delete, isFalse);
    expect([food.name, food.kcalPer100g, food.proteinPer100g], ['Ful', 150, 8]);
    expect(
      food.servings.first,
      const ServingOption(label: '200 g', grams: 200),
    );
  });

  testWidgets('create: missing kcal shows the hint and stays open', (
    tester,
  ) async {
    final popped = await open(tester, const CreateFoodDialog(name: 'Ful'));
    await tester.enterText(find.widgetWithText(TextField, 'Grams'), '200');
    await tester.tap(find.text('Save food'));
    await tester.pump();
    expect(find.text('Add a name, the serving grams and kcal'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'kcal'), 'abc');
    await tester.tap(find.text('Save food'));
    await tester.pump();
    expect(popped, isEmpty);
    expect(find.text('Create food'), findsOneWidget);
  });

  testWidgets('edit: shows per-serving values and keeps the id', (
    tester,
  ) async {
    final popped = await open(tester, const CreateFoodDialog(food: koshari));
    expect(find.text('Edit food'), findsOneWidget);
    expect(find.text('525'), findsOneWidget); // 150 kcal/100 g × 350 g
    expect(find.text('17.5'), findsOneWidget);

    await tester.enterText(find.text('Koshari'), 'Koshari (big)');
    await tester.tap(find.text('Save food'));
    await tester.pumpAndSettle();

    final food = popped.single!.food;
    expect(
      [food.id, food.name, food.kcalPer100g],
      ['f1', 'Koshari (big)', 150],
    );
  });

  testWidgets('edit: Delete pops a delete request', (tester) async {
    final popped = await open(tester, const CreateFoodDialog(food: koshari));
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(popped.single!.delete, isTrue);
    expect(popped.single!.food.id, 'f1');
  });
}

import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/ids.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_input.dart';
import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';

/// What the dialog pops: the food to save, or (edit only) to delete.
typedef FoodFormResult = ({FoodItem food, bool delete});

/// A food the database does not know (e.g. koshari), entered once as one
/// serving's totals and stored per 100 g. With [food] it edits that custom
/// food instead and offers Delete. Pops a [FoodFormResult] or null.
class CreateFoodDialog extends StatefulWidget {
  const CreateFoodDialog({this.name = '', this.food, super.key});

  final String name;
  final FoodItem? food;

  @override
  State<CreateFoodDialog> createState() => _CreateFoodDialogState();
}

class _CreateFoodDialogState extends State<CreateFoodDialog> {
  late final _name = TextEditingController(
    text: widget.food?.name ?? widget.name,
  );
  final _serving = TextEditingController();
  final _grams = TextEditingController();
  final _kcal = TextEditingController();
  final _protein = TextEditingController();
  final _carbs = TextEditingController();
  final _fat = TextEditingController();
  var _error = '';

  @override
  void initState() {
    super.initState();
    final food = widget.food;
    if (food == null) {
      return;
    }
    // Back to the per-serving totals the user typed in.
    final serving = servingFor(food, '');
    final amount = amountForGrams(
      grams: serving.grams,
      kcalPer100g: food.kcalPer100g,
      proteinPer100g: food.proteinPer100g,
      carbsPer100g: food.carbsPer100g,
      fatPer100g: food.fatPer100g,
    );
    String show(double v) =>
        v == v.roundToDouble() ? v.round().toString() : v.toStringAsFixed(1);
    _serving.text = serving.label;
    _grams.text = show(serving.grams);
    _kcal.text = show(amount.kcal);
    _protein.text = show(amount.proteinG);
    _carbs.text = show(amount.carbsG);
    _fat.text = show(amount.fatG);
  }

  @override
  void dispose() {
    for (final c in [_name, _serving, _grams, _kcal, _protein, _carbs, _fat]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const number = TextInputType.numberWithOptions(decimal: true);
    Widget macro(TextEditingController c, String hint) => Expanded(
      child: AppInput(controller: c, hint: hint, keyboardType: number),
    );
    return AlertDialog(
      backgroundColor: context.colors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: context.colors.border),
      ),
      title: Text(
        widget.food == null ? 'Create food' : 'Edit food',
        style: context.type.h2,
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppInput(controller: _name, hint: 'Name, e.g. Koshari'),
            const SizedBox(height: AppSpace.s12),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: AppInput(controller: _serving, hint: 'Serving'),
                ),
                const SizedBox(width: AppSpace.s8),
                macro(_grams, 'Grams'),
              ],
            ),
            const SizedBox(height: AppSpace.s16),
            Text('PER SERVING', style: context.type.caption),
            const SizedBox(height: AppSpace.s8),
            AppInput(controller: _kcal, hint: 'kcal', keyboardType: number),
            const SizedBox(height: AppSpace.s8),
            Row(
              children: [
                macro(_protein, 'Protein g'),
                const SizedBox(width: AppSpace.s8),
                macro(_carbs, 'Carbs g'),
                const SizedBox(width: AppSpace.s8),
                macro(_fat, 'Fat g'),
              ],
            ),
            if (_error.isNotEmpty) ...[
              const SizedBox(height: AppSpace.s8),
              Text(
                _error,
                style: context.type.small.copyWith(
                  color: context.colors.warning,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        if (widget.food case final food?)
          AppButton(
            label: 'Delete',
            variant: AppButtonVariant.destructive,
            expand: false,
            onPressed: () =>
                Navigator.of(context).pop((food: food, delete: true)),
          ),
        AppButton(
          label: 'Save food',
          variant: AppButtonVariant.accent,
          expand: false,
          onPressed: _submit,
        ),
      ],
    );
  }

  /// Empty means 0 (macros are optional); null means not a number.
  static double? _read(TextEditingController c) {
    final text = c.text.trim().replaceAll(',', '.');
    return text.isEmpty ? 0 : double.tryParse(text);
  }

  void _submit() {
    final name = _name.text.trim();
    final grams = _read(_grams);
    final kcal = _read(_kcal);
    final macros = [_read(_protein), _read(_carbs), _read(_fat)];
    final missing = name.isEmpty || _kcal.text.trim().isEmpty;
    if (missing || grams == null || grams <= 0 || kcal == null) {
      setState(() => _error = 'Add a name, the serving grams and kcal');
      return;
    }
    if (kcal < 0 || macros.any((m) => m == null || m < 0)) {
      setState(() => _error = 'Numbers must be 0 or more');
      return;
    }
    final per100 = per100gFromServing(
      grams: grams,
      kcal: kcal,
      proteinG: macros[0]!,
      carbsG: macros[1]!,
      fatG: macros[2]!,
    );
    final label = _serving.text.trim();
    final result = (
      delete: false,
      food: FoodItem(
        id: widget.food?.id ?? newId(),
        mine: true,
        name: name,
        subtitle: 'Your food',
        source: 'custom',
        kcalPer100g: per100.kcal,
        proteinPer100g: per100.proteinG,
        carbsPer100g: per100.carbsG,
        fatPer100g: per100.fatG,
        servings: [
          ServingOption(
            label: label.isEmpty ? '${formatCount(grams)} g' : label,
            grams: grams,
          ),
          if (grams != 100) const ServingOption(label: '100 g', grams: 100),
        ],
      ),
    );
    Navigator.of(context).pop(result);
  }
}

/// Asks before deleting a custom food; true when the user confirms.
Future<bool> confirmDeleteFood(BuildContext context, String name) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: context.colors.card,
      title: Text('Delete $name?', style: context.type.h2),
      content: Text(
        'Meals you already logged keep their calories. '
        'Your crew will no longer find this food.',
        style: context.type.body,
      ),
      actions: [
        AppButton(
          label: 'Cancel',
          variant: AppButtonVariant.ghost,
          expand: false,
          onPressed: () => Navigator.of(context).pop(false),
        ),
        AppButton(
          label: 'Delete',
          variant: AppButtonVariant.destructive,
          expand: false,
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

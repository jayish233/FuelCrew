import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_input.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';

/// Edits the snapshot values of a logged item. Pops the updated [FoodLog],
/// or null when cancelled.
class EditLogDialog extends StatefulWidget {
  const EditLogDialog({required this.log, super.key});

  final FoodLog log;

  @override
  State<EditLogDialog> createState() => _EditLogDialogState();
}

class _EditLogDialogState extends State<EditLogDialog> {
  late final _label = TextEditingController(text: widget.log.label);
  late final _serving = TextEditingController(text: widget.log.servingLabel);
  late final _kcal = TextEditingController(text: _show(widget.log.kcal));
  late final _protein = TextEditingController(
    text: _show(widget.log.proteinG),
  );
  late final _carbs = TextEditingController(text: _show(widget.log.carbsG));
  late final _fat = TextEditingController(text: _show(widget.log.fatG));
  var _error = '';

  @override
  void dispose() {
    for (final c in [_label, _serving, _kcal, _protein, _carbs, _fat]) {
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
      title: Text('Edit log', style: context.type.h2),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppInput(controller: _label, hint: 'Name'),
            const SizedBox(height: AppSpace.s8),
            AppInput(controller: _serving, hint: 'Serving, e.g. 1 bowl'),
            const SizedBox(height: AppSpace.s16),
            Text('THIS SERVING', style: context.type.caption),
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
        AppButton(
          label: 'Save',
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

  static String _show(double value) =>
      value == value.roundToDouble() ? value.round().toString() : value.toStringAsFixed(1);

  void _submit() {
    final label = _label.text.trim();
    final kcal = _read(_kcal);
    final macros = [_read(_protein), _read(_carbs), _read(_fat)];
    if (label.isEmpty || _kcal.text.trim().isEmpty || kcal == null) {
      setState(() => _error = 'Add a name and calories');
      return;
    }
    if (kcal < 0 || macros.any((m) => m == null || m < 0)) {
      setState(() => _error = 'Numbers must be 0 or more');
      return;
    }
    Navigator.of(context).pop(
      widget.log.copyWith(
        label: label,
        servingLabel: _serving.text.trim(),
        kcal: kcal,
        proteinG: macros[0]!,
        carbsG: macros[1]!,
        fatG: macros[2]!,
      ),
    );
  }
}

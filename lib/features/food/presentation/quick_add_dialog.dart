import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_input.dart';
import 'package:fuelcrew/features/food/presentation/log_factory.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';

class QuickAddDialog extends StatefulWidget {
  const QuickAddDialog({required this.meal, required this.date, super.key});

  final MealType meal;
  final DateTime date;

  @override
  State<QuickAddDialog> createState() => _QuickAddDialogState();
}

class _QuickAddDialogState extends State<QuickAddDialog> {
  final _label = TextEditingController();
  final _kcal = TextEditingController();
  var _error = '';

  @override
  void dispose() {
    _label.dispose();
    _kcal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: context.colors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: context.colors.border),
      ),
      title: Text('Quick add', style: context.type.h2),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppInput(controller: _label, hint: 'Label'),
          const SizedBox(height: AppSpace.s12),
          AppInput(
            controller: _kcal,
            hint: 'kcal',
            keyboardType: TextInputType.number,
          ),
          if (_error.isNotEmpty) ...[
            const SizedBox(height: AppSpace.s8),
            Text(
              _error,
              style: context.type.small.copyWith(color: context.colors.warning),
            ),
          ],
        ],
      ),
      actions: [
        AppButton(
          label: 'Add to ${widget.meal.label}',
          variant: AppButtonVariant.accent,
          expand: false,
          onPressed: _submit,
        ),
      ],
    );
  }

  void _submit() {
    final kcal = double.tryParse(_kcal.text.trim());
    if (_label.text.trim().isEmpty || kcal == null || kcal <= 0) {
      setState(() => _error = 'Add a label and calories');
      return;
    }
    Navigator.of(context).pop(
      logFromQuickAdd(
        label: _label.text.trim(),
        kcal: kcal,
        meal: widget.meal,
        date: widget.date,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_input.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/features/progress/presentation/progress_controller.dart';

/// Opens the weigh-in dialog and saves today's weight.
class LogWeightButton extends ConsumerWidget {
  const LogWeightButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppButton(
      label: 'Log weight',
      variant: AppButtonVariant.outline,
      onPressed: () => _log(context, ref),
    );
  }

  Future<void> _log(BuildContext context, WidgetRef ref) async {
    final kg = await showDialog<double>(
      context: context,
      builder: (_) => const _WeightDialog(),
    );
    if (kg == null || !context.mounted) {
      return;
    }
    final error = await ref
        .read(progressControllerProvider.notifier)
        .logWeight(kg);
    if (context.mounted) {
      showAppToast(context, error ?? 'Weight saved');
    }
  }
}

class _WeightDialog extends StatefulWidget {
  const _WeightDialog();

  @override
  State<_WeightDialog> createState() => _WeightDialogState();
}

class _WeightDialogState extends State<_WeightDialog> {
  final _kg = TextEditingController();
  var _error = '';

  @override
  void dispose() {
    _kg.dispose();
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
      title: Text("Today's weight", style: context.type.h2),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppInput(
            controller: _kg,
            hint: 'kg',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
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
          label: 'Cancel',
          variant: AppButtonVariant.ghost,
          expand: false,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(label: 'Save', expand: false, onPressed: _submit),
      ],
    );
  }

  void _submit() {
    // Accept a comma decimal ("74,6") as typed on many keyboards.
    final kg = double.tryParse(_kg.text.trim().replaceAll(',', '.'));
    // Same bounds as the weight_logs check constraint.
    if (kg == null || kg <= 0 || kg >= 500) {
      setState(() => _error = 'Enter your weight in kg');
      return;
    }
    Navigator.of(context).pop(kg);
  }
}

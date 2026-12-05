import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/features/crew/presentation/crew_controller.dart';

/// Asks first, then leaves; the screen falls back to Create / Join.
class LeaveCrewButton extends ConsumerWidget {
  const LeaveCrewButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppButton(
      label: 'Leave crew',
      variant: AppButtonVariant.outline,
      onPressed: () => _confirmLeave(context, ref),
    );
  }

  Future<void> _confirmLeave(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Leave crew?', style: context.type.h2),
        content: Text(
          'Your logs stay yours. You can join again with the invite code.',
          style: context.type.body,
        ),
        actions: [
          AppButton(
            label: 'Cancel',
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.of(context).pop(false),
          ),
          AppButton(
            label: 'Leave',
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) {
      return;
    }
    final message = await ref.read(crewControllerProvider.notifier).leave();
    if (message != null && context.mounted) {
      showAppToast(context, message);
    }
  }
}

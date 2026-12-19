import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/presentation/edit_log_dialog.dart';
import 'package:fuelcrew/features/today/presentation/today_controller.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

enum _LogAction { edit, delete }

/// Tapping a meal row: Edit opens [EditLogDialog], Delete asks first.
Future<void> showLogActions(
  BuildContext context,
  WidgetRef ref,
  FoodLog log,
) async {
  final controller = ref.read(todayControllerProvider.notifier);
  final action = await showModalBottomSheet<_LogAction>(
    context: context,
    backgroundColor: context.colors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
    ),
    builder: (context) => _LogActionsSheet(log: log),
  );
  if (action == null || !context.mounted) {
    return;
  }
  switch (action) {
    case _LogAction.edit:
      final edited = await showDialog<FoodLog>(
        context: context,
        builder: (context) => EditLogDialog(log: log),
      );
      if (edited == null || !context.mounted) {
        return;
      }
      final error = await controller.updateLog(edited);
      if (!context.mounted) {
        return;
      }
      showAppToast(context, error ?? '${edited.label} updated');
    case _LogAction.delete:
      final confirmed = await _confirmDelete(context, log);
      if (!confirmed || !context.mounted) {
        return;
      }
      final error = await controller.deleteLog(log);
      if (!context.mounted) {
        return;
      }
      showAppToast(context, error ?? '${log.label} removed');
  }
}

class _LogActionsSheet extends StatelessWidget {
  const _LogActionsSheet({required this.log});

  final FoodLog log;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final protein = formatMacro(log.proteinG);
    final carbs = formatMacro(log.carbsG);
    final fat = formatMacro(log.fatG);
    final details = [
      if (log.servingLabel.isNotEmpty) log.servingLabel,
      '${formatCount(log.kcal)} kcal',
      'P $protein · C $carbs · F $fat',
    ].join(' · ');
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpace.screen,
          AppSpace.s16,
          AppSpace.screen,
          AppSpace.s16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              log.label,
              style: context.type.h2,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpace.s4),
            Text(
              details,
              style: context.type.small.copyWith(
                color: colors.mutedForeground,
              ),
            ),
            const SizedBox(height: AppSpace.s16),
            AppButton(
              label: 'Edit',
              variant: AppButtonVariant.outline,
              leading: Icon(
                LucideIcons.pencil,
                size: AppSize.icon,
                color: colors.foreground,
              ),
              onPressed: () => Navigator.of(context).pop(_LogAction.edit),
            ),
            const SizedBox(height: AppSpace.s8),
            AppButton(
              label: 'Delete',
              variant: AppButtonVariant.destructive,
              leading: Icon(
                LucideIcons.trash2,
                size: AppSize.icon,
                color: colors.foreground,
              ),
              onPressed: () => Navigator.of(context).pop(_LogAction.delete),
            ),
          ],
        ),
      ),
    );
  }
}

Future<bool> _confirmDelete(BuildContext context, FoodLog log) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: context.colors.card,
      title: Text('Delete ${log.label}?', style: context.type.h2),
      content: Text(
        'This removes it from ${log.meal.label} on '
        '${formatDayLabel(log.logDate)}.',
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

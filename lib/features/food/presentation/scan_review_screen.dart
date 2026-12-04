import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_badge.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/features/food/domain/scan_item.dart';
import 'package:fuelcrew/features/food/domain/scan_state.dart';
import 'package:fuelcrew/features/food/presentation/scan_controller.dart';
import 'package:fuelcrew/features/food/presentation/scan_photo_pane.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// AI photo scan: pick a photo, review Gemini's rows, log on button press.
class ScanReviewScreen extends ConsumerWidget {
  const ScanReviewScreen({required this.meal, super.key});

  final MealType meal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(scanControllerProvider);
    return Scaffold(
      backgroundColor: context.colors.background,
      body: Column(
        children: [
          Expanded(child: ScanPhotoPane(state: state)),
          if (state.items != null)
            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.62,
              ),
              child: _ReviewSheet(meal: meal, state: state),
            ),
        ],
      ),
    );
  }
}

ScaledAmount _amount(ScanItem item) {
  return amountForGrams(
    grams: item.grams,
    kcalPer100g: item.kcalPer100g,
    proteinPer100g: item.proteinPer100g,
    carbsPer100g: item.carbsPer100g,
    fatPer100g: item.fatPer100g,
  );
}

ScaledAmount _totals(List<ScanItem> items) {
  var total = const ScaledAmount(kcal: 0, proteinG: 0, carbsG: 0, fatG: 0);
  for (final item in items) {
    final amount = _amount(item);
    total = ScaledAmount(
      kcal: total.kcal + amount.kcal,
      proteinG: total.proteinG + amount.proteinG,
      carbsG: total.carbsG + amount.carbsG,
      fatG: total.fatG + amount.fatG,
    );
  }
  return total;
}

class _ReviewSheet extends ConsumerWidget {
  const _ReviewSheet({required this.meal, required this.state});

  final MealType meal;
  final ScanState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final items = state.items ?? const <ScanItem>[];
    final totals = _totals(items);
    final notifier = ref.read(scanControllerProvider.notifier);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.xl),
        ),
        border: Border(top: BorderSide(color: colors.border)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpace.screen,
          AppSpace.s16,
          AppSpace.screen,
          AppSpace.s24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text('Review your plate', style: context.type.h1),
                ),
                Text('Tap to edit', style: context.type.small),
              ],
            ),
            const SizedBox(height: AppSpace.s12),
            if (items.isEmpty)
              Text('No food found in this photo.', style: context.type.small),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                children: [for (final item in items) _ScanRow(item: item)],
              ),
            ),
            TextButton(
              onPressed: notifier.addMissedItem,
              child: Text(
                '+ Add a missed item',
                style: context.type.body.copyWith(color: colors.foreground),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Attach photo to this meal',
                    style: context.type.body,
                  ),
                ),
                Switch(
                  value: state.attachPhoto,
                  activeThumbColor: colors.accent,
                  onChanged: (value) => notifier.setAttachPhoto(attach: value),
                ),
              ],
            ),
            Row(
              children: [
                Text(formatCount(totals.kcal), style: context.type.display),
                const SizedBox(width: AppSpace.s8),
                Text('kcal', style: context.type.small),
                const Spacer(),
                Text(
                  'P ${formatMacro(totals.proteinG)} · '
                  'C ${formatMacro(totals.carbsG)} · '
                  'F ${formatMacro(totals.fatG)}',
                  style: context.type.small.copyWith(color: colors.foreground),
                ),
              ],
            ),
            const SizedBox(height: AppSpace.s12),
            AppButton(
              label: 'Log all to ${meal.label}',
              variant: AppButtonVariant.accent,
              onPressed: state.saving ? null : () => _logAll(context, ref),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _logAll(BuildContext context, WidgetRef ref) async {
    final result = await ref.read(scanControllerProvider.notifier).logAll(meal);
    if (!context.mounted || result.message.isEmpty) {
      return;
    }
    showAppToast(context, result.message);
    if (result.logged) {
      context.go('/today');
    }
  }
}

class _ScanRow extends ConsumerWidget {
  const _ScanRow({required this.item});

  final ScanItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final amount = _amount(item);
    final low = item.confidence == ScanConfidence.checkPortion;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.s8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: colors.border),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.s12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.name, style: context.type.body),
                    const SizedBox(height: AppSpace.s8),
                    Row(
                      children: [
                        _GramStep(
                          label: '${item.grams.round()} g',
                          onMinus: () => ref
                              .read(scanControllerProvider.notifier)
                              .changeGrams(item.id, item.grams - 10),
                          onPlus: () => ref
                              .read(scanControllerProvider.notifier)
                              .changeGrams(item.id, item.grams + 10),
                        ),
                        const SizedBox(width: AppSpace.s8),
                        AppBadge(
                          label: low ? 'Check portion' : 'High',
                          color: low ? colors.warning : colors.accent,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Text(formatCount(amount.kcal), style: context.type.monoLarge),
            ],
          ),
        ),
      ),
    );
  }
}

class _GramStep extends StatelessWidget {
  const _GramStep({
    required this.label,
    required this.onMinus,
    required this.onPlus,
  });

  final String label;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Mini(icon: LucideIcons.minus, onPressed: onMinus),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.s8),
          child: Text(label, style: context.type.small),
        ),
        _Mini(icon: LucideIcons.plus, onPressed: onPlus),
      ],
    );
  }
}

class _Mini extends StatelessWidget {
  const _Mini({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Icon(icon, size: 16, color: context.colors.foreground),
    );
  }
}

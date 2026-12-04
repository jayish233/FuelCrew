import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_badge.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/features/food/domain/scan_item.dart';
import 'package:fuelcrew/features/food/presentation/log_factory.dart';
import 'package:fuelcrew/features/food/presentation/scan_controller.dart';
import 'package:fuelcrew/features/today/presentation/today_controller.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ScanReviewScreen extends ConsumerWidget {
  const ScanReviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(scanControllerProvider);
    final totals = _totals(items);
    return Scaffold(
      backgroundColor: context.colors.background,
      body: Column(
        children: [
          const Expanded(child: _CameraPreview()),
          _ReviewSheet(items: items, totals: totals),
        ],
      ),
    );
  }

  ScaledAmount _totals(List<ScanItem> items) {
    var kcal = 0.0;
    var protein = 0.0;
    var carbs = 0.0;
    var fat = 0.0;
    for (final item in items) {
      final amount = _amount(item);
      kcal += amount.kcal;
      protein += amount.proteinG;
      carbs += amount.carbsG;
      fat += amount.fatG;
    }
    return ScaledAmount(
      kcal: kcal,
      proteinG: protein,
      carbsG: carbs,
      fatG: fat,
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

class _CameraPreview extends StatelessWidget {
  const _CameraPreview();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.all(AppSpace.screen),
        child: Column(
          children: [
            Row(
              children: [
                _RoundIcon(icon: LucideIcons.x, onPressed: () => context.pop()),
                const Spacer(),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.card,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                    border: Border.all(color: colors.border),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpace.s12,
                      vertical: AppSpace.s8,
                    ),
                    child: Text(
                      'Gemini · 3 found',
                      style: context.type.small.copyWith(
                        color: colors.foreground,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Container(
              width: 180,
              height: 180,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: colors.border),
              ),
              child: Text('[Plate photo]', style: context.type.small),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

class _ReviewSheet extends ConsumerWidget {
  const _ReviewSheet({required this.items, required this.totals});

  final List<ScanItem> items;
  final ScaledAmount totals;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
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
            for (final item in items) _ScanRow(item: item),
            TextButton(
              onPressed: () {
                ref.read(scanControllerProvider.notifier).addMissedItem();
              },
              child: Text(
                '+ Add a missed item',
                style: context.type.body.copyWith(color: colors.foreground),
              ),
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
              label: 'Log all to Dinner',
              variant: AppButtonVariant.accent,
              onPressed: () => _logAll(context, ref),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _logAll(BuildContext context, WidgetRef ref) async {
    final today = ref.read(todayControllerProvider);
    final items = ref.read(scanControllerProvider);
    final logs = [
      for (final item in items)
        if (item.grams > 0) logFromScan(item: item, date: today.date),
    ];
    if (logs.isEmpty) {
      showAppToast(context, 'Nothing to log');
      return;
    }
    final error = await ref
        .read(todayControllerProvider.notifier)
        .addLogs(logs);
    if (!context.mounted) {
      return;
    }
    if (error != null) {
      showAppToast(context, error);
      return;
    }
    showAppToast(context, 'Logged to Dinner');
    context.go('/today');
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

class _RoundIcon extends StatelessWidget {
  const _RoundIcon({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      customBorder: const CircleBorder(),
      child: Ink(
        width: AppSize.touch,
        height: AppSize.touch,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.colors.card,
          border: Border.all(color: context.colors.border),
        ),
        child: Icon(icon, size: AppSize.icon),
      ),
    );
  }
}

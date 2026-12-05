import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_card.dart';
import 'package:fuelcrew/core/widgets/app_tabs.dart';
import 'package:fuelcrew/features/progress/domain/progress_snapshot.dart';
import 'package:fuelcrew/features/progress/presentation/calorie_bar_card.dart';
import 'package:fuelcrew/features/progress/presentation/progress_controller.dart';
import 'package:fuelcrew/features/progress/presentation/weight_chart_card.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final range = ref.watch(progressControllerProvider);
    final snapshot = ref.watch(progressSnapshotProvider(range));
    return RefreshIndicator(
      color: context.colors.accent,
      onRefresh: () => ref.refresh(progressSnapshotProvider(range).future),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          AppSpace.screen,
          AppSpace.s16,
          AppSpace.screen,
          120,
        ),
        children: [
          Row(
            children: [
              Expanded(child: Text('Progress', style: context.type.h1)),
              SizedBox(
                width: 220,
                child: AppTabs(
                  labels: const ['Week', 'Month', 'All'],
                  index: range.index,
                  onChanged: (index) {
                    ref
                        .read(progressControllerProvider.notifier)
                        .select(ProgressRange.values[index]);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.s16),
          switch (snapshot) {
            AsyncValue(hasValue: true, :final value?) => _Charts(
              snapshot: value,
            ),
            AsyncError() => _LoadError(range: range),
            _ => Padding(
              padding: const EdgeInsets.only(top: AppSpace.s32),
              child: Center(
                child: CircularProgressIndicator(color: context.colors.accent),
              ),
            ),
          },
        ],
      ),
    );
  }
}

class _LoadError extends ConsumerWidget {
  const _LoadError({required this.range});

  final ProgressRange range;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        const SizedBox(height: AppSpace.s32),
        Text('Could not load your progress', style: context.type.body),
        const SizedBox(height: AppSpace.s12),
        AppButton(
          label: 'Retry',
          variant: AppButtonVariant.secondary,
          expand: false,
          onPressed: () => ref.invalidate(progressSnapshotProvider(range)),
        ),
      ],
    );
  }
}

class _Charts extends StatelessWidget {
  const _Charts({required this.snapshot});

  final ProgressSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _StatTile(
                label: 'Adherence',
                value: '${snapshot.adherencePercent}%',
              ),
            ),
            const SizedBox(width: AppSpace.s8),
            Expanded(
              child: _StatTile(
                label: 'Avg kcal',
                value: formatCount(snapshot.avgKcal),
              ),
            ),
            const SizedBox(width: AppSpace.s8),
            Expanded(
              child: _StatTile(
                label: 'Avg protein',
                value: '${snapshot.avgProtein}g',
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpace.s12),
        WeightChartCard(snapshot: snapshot),
        const SizedBox(height: AppSpace.s12),
        CalorieBarCard(snapshot: snapshot),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpace.s12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: context.type.small),
          const SizedBox(height: AppSpace.s8),
          Text(value, style: context.type.monoLarge),
        ],
      ),
    );
  }
}

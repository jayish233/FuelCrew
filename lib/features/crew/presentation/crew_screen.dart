import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_card.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/features/crew/domain/crew_snapshot.dart';
import 'package:fuelcrew/features/crew/presentation/crew_controller.dart';
import 'package:fuelcrew/features/crew/presentation/crew_setup.dart';
import 'package:fuelcrew/features/crew/presentation/leave_crew_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class CrewScreen extends ConsumerWidget {
  const CrewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // hasValue keeps the board on screen while a pull-to-refresh reloads it.
    return switch (ref.watch(crewControllerProvider)) {
      AsyncValue(hasValue: true, value: final crew?) => RefreshIndicator(
        color: context.colors.accent,
        onRefresh: () => _refresh(context, ref),
        child: _CrewView(crew: crew),
      ),
      AsyncValue(hasValue: true) => const CrewSetup(),
      AsyncError() => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Could not load your crew', style: context.type.body),
            const SizedBox(height: AppSpace.s12),
            AppButton(
              label: 'Retry',
              variant: AppButtonVariant.secondary,
              onPressed: () => ref.invalidate(crewControllerProvider),
            ),
          ],
        ),
      ),
      _ => Center(
        child: CircularProgressIndicator(color: context.colors.accent),
      ),
    };
  }
}

Future<void> _refresh(BuildContext context, WidgetRef ref) async {
  try {
    ref.invalidate(crewControllerProvider);
    await ref.read(crewControllerProvider.future);
  } on Exception {
    if (context.mounted) {
      showAppToast(context, 'Could not refresh your crew');
    }
  }
}

class _CrewView extends StatelessWidget {
  const _CrewView({required this.crew});

  final CrewSnapshot crew;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpace.screen,
        AppSpace.s16,
        AppSpace.screen,
        120,
      ),
      children: [
        Text('YOUR CREW', style: context.type.caption),
        const SizedBox(height: AppSpace.s4),
        Row(
          children: [
            Expanded(child: Text(crew.name, style: context.type.h1)),
            _InviteChip(code: crew.inviteCode),
          ],
        ),
        const SizedBox(height: AppSpace.s16),
        _Leaderboard(members: crew.members),
        const SizedBox(height: AppSpace.s12),
        _Activity(items: crew.activity),
        const SizedBox(height: AppSpace.s12),
        const LeaveCrewButton(),
      ],
    );
  }
}

class _InviteChip extends StatelessWidget {
  const _InviteChip({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      onTap: () {
        unawaited(_copy(context));
      },
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Ink(
        height: AppSize.touch,
        padding: const EdgeInsets.symmetric(horizontal: AppSpace.s12),
        decoration: BoxDecoration(
          color: colors.muted,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: colors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(code, style: context.type.mono),
            const SizedBox(width: AppSpace.s8),
            Icon(
              LucideIcons.copy,
              size: AppSize.icon,
              color: colors.foreground,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (!context.mounted) {
      return;
    }
    showAppToast(context, 'Invite code copied');
  }
}

class _Leaderboard extends StatelessWidget {
  const _Leaderboard({required this.members});

  final List<CrewMember> members;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Text('This week', style: context.type.h2)),
              Text('Ranked by consistency', style: context.type.small),
            ],
          ),
          const SizedBox(height: AppSpace.s12),
          for (final member in members) _MemberRow(member: member),
        ],
      ),
    );
  }
}

class _MemberRow extends StatelessWidget {
  const _MemberRow({required this.member});

  final CrewMember member;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final leading = member.rank == 1;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.s8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: leading ? colors.accent.withValues(alpha: 0.12) : null,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.s8),
          child: Row(
            children: [
              SizedBox(
                width: 24,
                child: Text(
                  '${member.rank}',
                  style: context.type.mono.copyWith(
                    color: leading ? colors.accent : colors.foreground,
                  ),
                ),
              ),
              CircleAvatar(
                radius: AppSize.avatar / 2,
                backgroundColor: colors.muted,
                child: Text(member.initials, style: context.type.caption),
              ),
              const SizedBox(width: AppSpace.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(member.name, style: context.type.body),
                    Text(member.detail, style: context.type.small),
                  ],
                ),
              ),
              if (member.needsNudge)
                _NudgeButton(member: member)
              else
                Text('${member.score}', style: context.type.monoLarge),
            ],
          ),
        ),
      ),
    );
  }
}

class _NudgeButton extends ConsumerWidget {
  const _NudgeButton({required this.member});

  final CrewMember member;

  Future<void> _nudge(BuildContext context, WidgetRef ref) async {
    final message = await ref
        .read(crewControllerProvider.notifier)
        .nudge(member);
    if (context.mounted) {
      showAppToast(context, message);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    return TextButton(
      onPressed: () => unawaited(_nudge(context, ref)),
      style: TextButton.styleFrom(
        minimumSize: const Size(AppSize.touch, AppSize.touch),
        side: BorderSide(color: colors.border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
      child: Text(
        'Nudge',
        style: context.type.small.copyWith(color: colors.foreground),
      ),
    );
  }
}

class _Activity extends StatelessWidget {
  const _Activity({required this.items});

  final List<CrewActivity> items;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Activity', style: context.type.h2),
          const SizedBox(height: AppSpace.s12),
          if (items.isEmpty)
            Text('No activity yet', style: context.type.small)
          else
            for (final item in items) _ActivityRow(item: item),
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.item});

  final CrewActivity item;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final dot = switch (item.tone) {
      'protein' => colors.protein,
      'accent' => colors.accent,
      _ => colors.mutedForeground,
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.s12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: AppSpace.s4),
            child: DecoratedBox(
              decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
              child: const SizedBox.square(dimension: 8),
            ),
          ),
          const SizedBox(width: AppSpace.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.text, style: context.type.body),
                Text(item.timeLabel, style: context.type.small),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

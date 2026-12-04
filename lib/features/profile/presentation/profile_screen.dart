import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_card.dart';
import 'package:fuelcrew/core/widgets/app_tabs.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/features/profile/presentation/profile_controller.dart';
import 'package:fuelcrew/features/profile/presentation/theme_controller.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileControllerProvider);
    final mode = ref.watch(themeModeControllerProvider);
    final fullShare = profile.shareMode == 'full';
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.screen,
        AppSpace.s16,
        AppSpace.screen,
        120,
      ),
      children: [
        Text('Profile', style: context.type.h1),
        const SizedBox(height: AppSpace.s16),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(profile.displayName, style: context.type.h2),
              const SizedBox(height: AppSpace.s4),
              Text(
                '${profile.heightCm} cm · ${profile.weightKg.toStringAsFixed(1)} kg · ${profile.goal}',
                style: context.type.small,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.s12),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Targets', style: context.type.h2),
              const SizedBox(height: AppSpace.s12),
              Text(
                '${formatCount(profile.kcalTarget)} kcal',
                style: context.type.monoLarge,
              ),
              const SizedBox(height: AppSpace.s8),
              Text(
                'P ${profile.proteinG}g · C ${profile.carbsG}g · F ${profile.fatG}g',
                style: context.type.body,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.s12),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Theme', style: context.type.h2),
              const SizedBox(height: AppSpace.s12),
              AppTabs(
                labels: const ['Dark', 'Light', 'System'],
                index: switch (mode) {
                  ThemeMode.dark => 0,
                  ThemeMode.light => 1,
                  ThemeMode.system => 2,
                },
                onChanged: (index) {
                  final next = switch (index) {
                    0 => ThemeMode.dark,
                    1 => ThemeMode.light,
                    _ => ThemeMode.system,
                  };
                  ref.read(themeModeControllerProvider.notifier).setMode(next);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.s12),
        AppCard(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Crew privacy', style: context.type.h2),
                    Text(
                      fullShare ? 'Full food logs' : 'Summary only',
                      style: context.type.small,
                    ),
                  ],
                ),
              ),
              Switch(
                value: fullShare,
                activeThumbColor: context.colors.accent,
                onChanged: (value) {
                  ref
                      .read(profileControllerProvider.notifier)
                      .setShareMode(value ? 'full' : 'summary');
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.s12),
        AppButton(
          label: 'Replay onboarding',
          variant: AppButtonVariant.secondary,
          onPressed: () => context.push('/onboarding'),
        ),
        const SizedBox(height: AppSpace.s8),
        AppButton(
          label: 'Sign in',
          variant: AppButtonVariant.outline,
          onPressed: () => context.push('/sign-in'),
        ),
        const SizedBox(height: AppSpace.s8),
        AppButton(
          label: 'Meal reminders',
          variant: AppButtonVariant.ghost,
          onPressed: () {
            showAppToast(context, 'Reminders need the backend');
          },
        ),
        const SizedBox(height: AppSpace.s8),
        AppButton(
          label: 'Sign out',
          variant: AppButtonVariant.destructive,
          onPressed: () => _toast(
            context,
            ref.read(profileControllerProvider.notifier).signOut(),
          ),
        ),
        const SizedBox(height: AppSpace.s8),
        AppButton(
          label: 'Delete account',
          variant: AppButtonVariant.outline,
          onPressed: () => _toast(
            context,
            ref.read(profileControllerProvider.notifier).deleteAccount(),
          ),
        ),
      ],
    );
  }

  Future<void> _toast(BuildContext context, Future<String?> pending) async {
    final message = await pending;
    if (!context.mounted || message == null) {
      return;
    }
    showAppToast(context, message);
  }
}

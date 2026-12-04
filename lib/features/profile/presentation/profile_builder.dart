import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/features/profile/domain/user_profile.dart';
import 'package:fuelcrew/features/profile/presentation/profile_controller.dart';

/// Shows [builder] once the profile is loaded; spinner or retry otherwise.
class ProfileBuilder extends ConsumerWidget {
  const ProfileBuilder({required this.builder, super.key});

  final Widget Function(UserProfile profile) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (ref.watch(profileControllerProvider)) {
      AsyncData(:final value) => builder(value),
      AsyncError() => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Could not load your profile', style: context.type.body),
            const SizedBox(height: AppSpace.s12),
            AppButton(
              label: 'Retry',
              variant: AppButtonVariant.secondary,
              onPressed: () => ref.invalidate(profileControllerProvider),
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

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_input.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/core/widgets/fuel_mark.dart';
import 'package:fuelcrew/features/auth/presentation/auth_controller.dart';
import 'package:go_router/go_router.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.screen),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextButton(
                onPressed: () => context.pop(),
                child: Text('Close', style: context.type.body),
              ),
              const Spacer(),
              const Center(child: FuelMark()),
              const SizedBox(height: AppSpace.s16),
              Center(child: Text('FuelCrew', style: context.type.h1)),
              const SizedBox(height: AppSpace.s8),
              Center(
                child: Text(
                  'A private tracker for your crew',
                  style: context.type.small,
                ),
              ),
              const Spacer(),
              AppButton(
                label: 'Continue with Google',
                onPressed: () => _run(
                  ref.read(authControllerProvider.notifier).signInWithGoogle(),
                ),
              ),
              const SizedBox(height: AppSpace.s12),
              AppInput(controller: _email, hint: 'Email for a magic link'),
              const SizedBox(height: AppSpace.s12),
              AppButton(
                label: 'Send magic link',
                variant: AppButtonVariant.accent,
                onPressed: () {
                  if (_email.text.trim().isEmpty) {
                    showAppToast(context, 'Enter an email');
                    return;
                  }
                  unawaited(
                    _run(
                      ref
                          .read(authControllerProvider.notifier)
                          .sendMagicLink(_email.text.trim()),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _run(Future<String?> pending) async {
    final message = await pending;
    if (!mounted || message == null) {
      return;
    }
    showAppToast(context, message);
  }
}

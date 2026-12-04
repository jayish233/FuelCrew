import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_input.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/features/auth/presentation/auth_controller.dart';
import 'package:fuelcrew/features/auth/presentation/sign_in_hero.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _email = TextEditingController();
  final _emailFocus = FocusNode();

  @override
  void dispose() {
    _email.dispose();
    _emailFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      body: Stack(
        children: [
          const SignInBackdrop(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpace.screen,
                AppSpace.s8,
                AppSpace.screen,
                AppSpace.s20,
              ),
              child: Column(
                children: [
                  if (context.canPop())
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () => context.pop(),
                        child: Text('Close', style: context.type.body),
                      ),
                    ),
                  const Spacer(),
                  const SignInHero(),
                  const Spacer(),
                  AppButton(
                    label: 'Continue with Google',
                    leading: _GoogleMark(color: colors.primaryForeground),
                    onPressed: () => unawaited(
                      _run(
                        ref
                            .read(authControllerProvider.notifier)
                            .signInWithGoogle(),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpace.s20),
                  const _OrDivider(),
                  const SizedBox(height: AppSpace.s16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Email',
                      style: context.type.small.copyWith(
                        color: colors.foreground,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpace.s8),
                  AppInput(
                    controller: _email,
                    focusNode: _emailFocus,
                    hint: 'you@example.com',
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: AppSpace.s12),
                  AppButton(
                    label: 'Send magic link',
                    variant: AppButtonVariant.accent,
                    trailing: Icon(
                      LucideIcons.arrowRight,
                      size: AppSize.icon,
                      color: colors.onAccent,
                    ),
                    onPressed: _sendLink,
                  ),
                  const SizedBox(height: AppSpace.s16),
                  _JoinLine(onJoin: _emailFocus.requestFocus),
                  const SizedBox(height: AppSpace.s8),
                  Text(
                    "No passwords. We'll email you a one-tap sign-in link.",
                    style: context.type.small,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _sendLink() {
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
  }

  Future<void> _run(Future<String?> pending) async {
    final message = await pending;
    if (!mounted || message == null) {
      return;
    }
    showAppToast(context, message);
  }
}

class _GoogleMark extends StatelessWidget {
  const _GoogleMark({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color),
      ),
      child: Text(
        'G',
        style: context.type.small.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Expanded(child: Divider(color: colors.border)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.s12),
          child: Text('OR WITH EMAIL', style: context.type.caption),
        ),
        Expanded(child: Divider(color: colors.border)),
      ],
    );
  }
}

class _JoinLine extends StatelessWidget {
  const _JoinLine({required this.onJoin});

  final VoidCallback onJoin;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          const TextSpan(text: 'Are you new to the crew? '),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: GestureDetector(
              onTap: onJoin,
              child: Text(
                'Join the crew',
                style: context.type.body.copyWith(
                  color: context.colors.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
      style: context.type.body.copyWith(color: context.colors.mutedForeground),
      textAlign: TextAlign.center,
    );
  }
}

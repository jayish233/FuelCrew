import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/fuel_mark.dart';

class SignInBackdrop extends StatelessWidget {
  const SignInBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _GridPainter(
        line: context.colors.border.withValues(alpha: 0.45),
        glow: context.colors.accent,
      ),
      child: const SizedBox.expand(),
    );
  }
}

class SignInHero extends StatelessWidget {
  const SignInHero({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        const FuelMark(size: 88),
        const SizedBox(height: AppSpace.s20),
        Text.rich(
          TextSpan(
            children: [
              const TextSpan(text: 'Fuel'),
              TextSpan(
                text: 'Crew',
                style: TextStyle(color: colors.accent),
              ),
            ],
          ),
          style: context.type.h1,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpace.s8),
        Text(
          'Track every bite. Keep each other\nhonest.',
          style: context.type.body.copyWith(color: colors.mutedForeground),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpace.s16),
        const _InvitePill(),
      ],
    );
  }
}

class _InvitePill extends StatelessWidget {
  const _InvitePill();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(AppRadius.full),
        border: Border.all(color: colors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpace.s8,
          AppSpace.s4,
          AppSpace.s12,
          AppSpace.s4,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _AvatarStack(),
            const SizedBox(width: AppSpace.s8),
            Text(
              'Invite-only for your crew',
              style: context.type.small.copyWith(color: colors.foreground),
            ),
          ],
        ),
      ),
    );
  }
}

class _AvatarStack extends StatelessWidget {
  const _AvatarStack();

  @override
  Widget build(BuildContext context) {
    const initials = ['RI', 'AR', 'KA'];
    return SizedBox(
      width: 28 + (initials.length - 1) * 18,
      height: 28,
      child: Stack(
        children: [
          for (var index = 0; index < initials.length; index++)
            Positioned(
              left: index * 18,
              child: _Initial(label: initials[index]),
            ),
        ],
      ),
    );
  }
}

class _Initial extends StatelessWidget {
  const _Initial({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.muted,
        shape: BoxShape.circle,
        border: Border.all(color: colors.card, width: 2),
      ),
      child: Text(label, style: context.type.caption),
    );
  }
}

class _GridPainter extends CustomPainter {
  const _GridPainter({required this.line, required this.glow});

  final Color line;
  final Color glow;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = line
      ..strokeWidth = 1;
    const step = 48.0;
    for (var x = 0.0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height * 0.62), paint);
    }
    for (var y = 0.0; y <= size.height * 0.62; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
    final glowPaint = Paint()
      ..shader =
          RadialGradient(
            colors: [glow.withValues(alpha: 0.22), glow.withValues(alpha: 0)],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width / 2, size.height * 0.28),
              radius: 220,
            ),
          );
    canvas.drawRect(Offset.zero & size, glowPaint);
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) {
    return oldDelegate.line != line || oldDelegate.glow != glow;
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_card.dart';
import 'package:fuelcrew/core/widgets/app_input.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/features/crew/presentation/crew_controller.dart';

/// Shown to a signed-in user who is not in a crew: start one or join by code.
class CrewSetup extends ConsumerStatefulWidget {
  const CrewSetup({super.key});

  @override
  ConsumerState<CrewSetup> createState() => _CrewSetupState();
}

class _CrewSetupState extends ConsumerState<CrewSetup> {
  final _name = TextEditingController();
  final _code = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit(
    Future<String?> Function(CrewController crew) action,
  ) async {
    setState(() => _busy = true);
    final error = await action(ref.read(crewControllerProvider.notifier));
    if (!mounted) {
      return;
    }
    setState(() => _busy = false);
    if (error != null) {
      showAppToast(context, error);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.screen,
        AppSpace.s16,
        AppSpace.screen,
        120,
      ),
      children: [
        Text('YOUR CREW', style: context.type.caption),
        const SizedBox(height: AppSpace.s4),
        Text('No crew yet', style: context.type.h1),
        const SizedBox(height: AppSpace.s16),
        _Section(
          title: 'Start a crew',
          hint: 'Crew name',
          input: _name,
          label: 'Create crew',
          onPressed: _busy || _name.text.trim().isEmpty
              ? null
              : () => _submit((crew) => crew.create(_name.text)),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: AppSpace.s12),
        _Section(
          title: 'Join a crew',
          hint: '6-character code',
          input: _code,
          label: 'Join with code',
          onPressed: _busy || _code.text.trim().length != 6
              ? null
              : () => _submit((crew) => crew.join(_code.text)),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.hint,
    required this.input,
    required this.label,
    required this.onPressed,
    required this.onChanged,
  });

  final String title;
  final String hint;
  final TextEditingController input;
  final String label;
  final VoidCallback? onPressed;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: context.type.h2),
          const SizedBox(height: AppSpace.s12),
          AppInput(controller: input, hint: hint, onChanged: onChanged),
          const SizedBox(height: AppSpace.s12),
          AppButton(label: label, onPressed: onPressed),
        ],
      ),
    );
  }
}

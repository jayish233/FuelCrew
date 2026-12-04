import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/features/food/domain/scan_state.dart';
import 'package:fuelcrew/features/food/presentation/scan_controller.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Top half of the AI scan: pick a photo, then show it while Gemini works.
class ScanPhotoPane extends ConsumerWidget {
  const ScanPhotoPane({required this.state, super.key});

  final ScanState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photo = state.photo;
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
                _Pill(label: _status),
              ],
            ),
            const SizedBox(height: AppSpace.s16),
            Expanded(
              child: photo == null
                  ? _Picker(onPick: (source) => _pick(context, ref, source))
                  : Stack(
                      fit: StackFit.expand,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadius.xl),
                          child: Image.memory(photo, fit: BoxFit.cover),
                        ),
                        if (state.scanning)
                          Center(
                            child: CircularProgressIndicator(
                              color: context.colors.accent,
                            ),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  String get _status => switch (state) {
    ScanState(photo: null) => 'AI scan',
    ScanState(scanning: true) => 'Scanning…',
    ScanState(:final items) => 'Gemini · ${items?.length ?? 0} found',
  };

  Future<void> _pick(
    BuildContext context,
    WidgetRef ref,
    ImageSource source,
  ) async {
    final XFile? file;
    try {
      // Resized on the phone: ~1024 px JPEG is plenty for Gemini.
      file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 80,
      );
    } on PlatformException {
      if (context.mounted) {
        showAppToast(context, 'Allow camera and photo access in Settings');
      }
      return;
    }
    if (file == null) {
      return;
    }
    final bytes = await file.readAsBytes();
    final name = file.name.toLowerCase();
    final mime = name.endsWith('.png')
        ? 'image/png'
        : name.endsWith('.heic')
        ? 'image/heic'
        : 'image/jpeg';
    final error = await ref
        .read(scanControllerProvider.notifier)
        .scan(bytes, mime);
    if (error != null && context.mounted) {
      showAppToast(context, error);
    }
  }
}

class _Picker extends StatelessWidget {
  const _Picker({required this.onPick});

  final ValueChanged<ImageSource> onPick;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          LucideIcons.camera,
          size: AppSize.ring / 4,
          color: context.colors.mutedForeground,
        ),
        const SizedBox(height: AppSpace.s16),
        Text('Snap your plate', style: context.type.h1),
        const SizedBox(height: AppSpace.s8),
        Text(
          'You review every item before anything is logged.',
          style: context.type.small,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpace.s24),
        AppButton(
          label: 'Take photo',
          variant: AppButtonVariant.accent,
          leading: const Icon(LucideIcons.camera, size: AppSize.icon),
          onPressed: () => onPick(ImageSource.camera),
        ),
        const SizedBox(height: AppSpace.s8),
        AppButton(
          label: 'Choose from library',
          variant: AppButtonVariant.secondary,
          leading: const Icon(LucideIcons.image, size: AppSize.icon),
          onPressed: () => onPick(ImageSource.gallery),
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label});

  final String label;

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
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpace.s12,
          vertical: AppSpace.s8,
        ),
        child: Text(
          label,
          style: context.type.small.copyWith(color: colors.foreground),
        ),
      ),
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

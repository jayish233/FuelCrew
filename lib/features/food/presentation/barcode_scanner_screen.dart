import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_input.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

/// Pops with the scanned (or typed) barcode, or null when closed.
class BarcodeScannerScreen extends StatefulWidget {
  const BarcodeScannerScreen({super.key});

  @override
  State<BarcodeScannerScreen> createState() => _BarcodeScannerScreenState();
}

class _BarcodeScannerScreenState extends State<BarcodeScannerScreen> {
  final _scanner = MobileScannerController(
    formats: const [
      BarcodeFormat.ean13,
      BarcodeFormat.ean8,
      BarcodeFormat.upcA,
      BarcodeFormat.upcE,
    ],
  );
  final _typed = TextEditingController();
  bool _done = false;

  @override
  void dispose() {
    unawaited(_scanner.dispose());
    _typed.dispose();
    super.dispose();
  }

  void _finish(String? code) {
    final value = code?.trim() ?? '';
    if (_done || value.isEmpty) {
      return;
    }
    _done = true; // the camera reports the same code many times a second
    context.pop(value);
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
              const SizedBox(height: AppSpace.s12),
              Text('Scan a barcode', style: context.type.h1),
              const SizedBox(height: AppSpace.s4),
              Text(
                'Point the camera at the barcode on the pack.',
                style: context.type.small,
              ),
              const SizedBox(height: AppSpace.s16),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: MobileScanner(
                    controller: _scanner,
                    onDetect: (capture) =>
                        _finish(capture.barcodes.firstOrNull?.rawValue),
                    errorBuilder: (context, error) => Center(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpace.s16),
                        child: Text(
                          error.errorCode ==
                                  MobileScannerErrorCode.permissionDenied
                              ? 'Camera access is off. Allow it in Settings, '
                                    'or type the code below.'
                              : 'Camera unavailable. Type the code below.',
                          style: context.type.body,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpace.s16),
              AppInput(
                controller: _typed,
                hint: 'Or type the barcode number',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: AppSpace.s12),
              AppButton(
                label: 'Look up',
                variant: AppButtonVariant.secondary,
                onPressed: () => _finish(_typed.text),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

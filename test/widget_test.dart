import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/app/theme/app_theme.dart';
import 'package:fuelcrew/features/today/presentation/today_screen.dart';

void main() {
  testWidgets('Today shows the fixture day', (tester) async {
    tester.view.physicalSize = const Size(400, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        child: MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: MaterialApp(
            theme: AppTheme.dark(useNetworkFonts: false),
            home: const Scaffold(body: TodayScreen()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle(); // profile loads asynchronously

    expect(find.text('780'), findsOneWidget);
    expect(find.textContaining('Masala oats'), findsOneWidget);
    expect(find.textContaining('Boiled eggs'), findsOneWidget);
    expect(find.textContaining('Paneer bhurji'), findsOneWidget);
    expect(find.textContaining('Dal tadka'), findsOneWidget);
  });
}

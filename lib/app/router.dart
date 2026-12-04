import 'package:flutter/foundation.dart';
import 'package:fuelcrew/features/auth/presentation/session_controller.dart';
import 'package:fuelcrew/features/auth/presentation/sign_in_screen.dart';
import 'package:fuelcrew/features/crew/presentation/crew_screen.dart';
import 'package:fuelcrew/features/food/presentation/barcode_scanner_screen.dart';
import 'package:fuelcrew/features/food/presentation/scan_review_screen.dart';
import 'package:fuelcrew/features/onboarding/presentation/onboarding_screen.dart';
import 'package:fuelcrew/features/profile/presentation/profile_screen.dart';
import 'package:fuelcrew/features/progress/presentation/progress_screen.dart';
import 'package:fuelcrew/features/shell/presentation/app_shell.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/presentation/today_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

const _appPaths = {
  '/today',
  '/progress',
  '/crew',
  '/profile',
  '/onboarding',
  '/scan',
  '/barcode',
};

/// Where to send [path] for this [status]; null means stay.
String? sessionRedirect(SessionStatus status, String path) {
  return switch (status) {
    SessionStatus.loading => null,
    SessionStatus.signedOut => path == '/sign-in' ? null : '/sign-in',
    SessionStatus.needsOnboarding =>
      path == '/onboarding' ? null : '/onboarding',
    // Also catches the magic-link deep link, which arrives as an unknown path.
    SessionStatus.ready => _appPaths.contains(path) ? null : '/today',
  };
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final session = ValueNotifier(ref.read(sessionControllerProvider));
  ref.listen(sessionControllerProvider, (_, next) => session.value = next);
  final router = _buildRouter(session);
  ref.onDispose(() {
    router.dispose();
    session.dispose();
  });
  return router;
}

GoRouter _buildRouter(ValueListenable<SessionStatus> session) => GoRouter(
  initialLocation: '/today',
  refreshListenable: session,
  redirect: (context, state) => sessionRedirect(session.value, state.uri.path),
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AppShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/today',
              builder: (context, state) => const TodayScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/progress',
              builder: (context, state) => const ProgressScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/crew',
              builder: (context, state) => const CrewScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/sign-in',
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      path: '/scan',
      builder: (context, state) => ScanReviewScreen(
        meal:
            MealType.values.asNameMap()[state.uri.queryParameters['meal']] ??
            MealType.dinner,
      ),
    ),
    GoRoute(
      path: '/barcode',
      builder: (context, state) => const BarcodeScannerScreen(),
    ),
  ],
);

import 'package:fuelcrew/features/auth/presentation/sign_in_screen.dart';
import 'package:fuelcrew/features/crew/presentation/crew_screen.dart';
import 'package:fuelcrew/features/food/presentation/scan_review_screen.dart';
import 'package:fuelcrew/features/onboarding/presentation/onboarding_screen.dart';
import 'package:fuelcrew/features/profile/presentation/profile_screen.dart';
import 'package:fuelcrew/features/progress/presentation/progress_screen.dart';
import 'package:fuelcrew/features/shell/presentation/app_shell.dart';
import 'package:fuelcrew/features/today/presentation/today_screen.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/today',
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
      builder: (context, state) => const ScanReviewScreen(),
    ),
  ],
);

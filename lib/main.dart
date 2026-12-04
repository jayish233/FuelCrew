import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/env.dart';
import 'package:fuelcrew/app/router.dart';
import 'package:fuelcrew/app/theme/app_theme.dart';
import 'package:fuelcrew/features/profile/presentation/theme_controller.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  if (Env.hasSupabase) {
    WidgetsFlutterBinding.ensureInitialized();
    await Supabase.initialize(
      url: Env.supabaseUrl,
      publishableKey: Env.supabaseAnonKey,
    );
  }
  runApp(const ProviderScope(child: FuelCrewApp()));
}

class FuelCrewApp extends ConsumerWidget {
  const FuelCrewApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeControllerProvider);
    return MaterialApp.router(
      title: 'FuelCrew',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: mode,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}

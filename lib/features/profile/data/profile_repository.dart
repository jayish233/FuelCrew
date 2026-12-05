import 'package:fuelcrew/app/env.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/profile/domain/user_profile.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'profile_repository.g.dart';

abstract class ProfileRepository {
  Future<Result<UserProfile>> load();

  /// Saves onboarding: body stats + targets on `profiles`, today's weight.
  Future<Result<Unit>> saveOnboarding(
    UserProfile profile,
    NutritionInput input,
  );

  Future<Result<Unit>> setShareMode(String shareMode);

  /// Deletes the auth user (rows cascade) and ends the local session.
  Future<Result<Unit>> deleteAccount();
}

final class FixtureProfileRepository implements ProfileRepository {
  const FixtureProfileRepository();

  @override
  Future<Result<UserProfile>> load() async {
    return const Success(
      UserProfile(
        displayName: 'Jayish',
        kcalTarget: 2200,
        proteinG: 140,
        carbsG: 245,
        fatG: 61,
        shareMode: 'full',
        weightKg: 74.6,
        heightCm: 175,
        goal: 'lose',
        bmr: 1702,
      ),
    );
  }

  /// Fixture mode keeps edits in memory only.
  @override
  Future<Result<Unit>> saveOnboarding(
    UserProfile profile,
    NutritionInput input,
  ) async => const Success(unit);

  @override
  Future<Result<Unit>> setShareMode(String shareMode) async =>
      const Success(unit);

  @override
  Future<Result<Unit>> deleteAccount() async {
    return const Failure('Backend not connected');
  }
}

final class SupabaseProfileRepository implements ProfileRepository {
  SupabaseProfileRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<Result<UserProfile>> load() => _guard((uid) async {
    final row = await _client
        .from('profiles')
        .select(
          'display_name, kcal_target, protein_g, carbs_g, fat_g, '
          'share_mode, height_cm, goal, unit_system, sex, birth_year',
        )
        .eq('id', uid)
        .single();
    final weight = await _client
        .from('weight_logs')
        .select('weight_kg')
        .eq('user_id', uid)
        .order('log_date') // postgrest default: descending
        .limit(1)
        .maybeSingle();
    // Columns are null until onboarding; the router keeps those users there.
    final weightKg = (weight?['weight_kg'] as num?)?.toDouble() ?? 0;
    final sex = Sex.values.asNameMap()[row['sex']];
    final birthYear = row['birth_year'] as int?;
    final heightCm = row['height_cm'] as num?;
    return UserProfile(
      displayName: row['display_name'] as String? ?? '',
      kcalTarget: row['kcal_target'] as int? ?? 0,
      proteinG: row['protein_g'] as int? ?? 0,
      carbsG: row['carbs_g'] as int? ?? 0,
      fatG: row['fat_g'] as int? ?? 0,
      shareMode: row['share_mode'] as String? ?? 'full',
      weightKg: weightKg,
      heightCm: heightCm?.round() ?? 0,
      goal: row['goal'] as String? ?? 'maintain',
      unitSystem: row['unit_system'] as String? ?? 'metric',
      bmr: sex == null || birthYear == null || heightCm == null || weightKg == 0
          ? null
          : bmrFor(
              sex: sex,
              ageYears: DateTime.now().year - birthYear,
              heightCm: heightCm.toDouble(),
              weightKg: weightKg,
            ),
    );
  });

  @override
  Future<Result<Unit>> saveOnboarding(
    UserProfile profile,
    NutritionInput input,
  ) => _guard((uid) async {
    final now = DateTime.now();
    // Weight first: height_cm on profiles is what marks onboarding done.
    await _client.from('weight_logs').upsert({
      'user_id': uid,
      'log_date': now.toIso8601String().substring(0, 10),
      'weight_kg': input.weightKg,
    }, onConflict: 'user_id,log_date');
    await _client.from('profiles').upsert({
      'id': uid,
      'display_name': profile.displayName,
      'sex': input.sex.name,
      'birth_year': now.year - input.ageYears,
      'height_cm': input.heightCm,
      'activity_level': input.activity.name,
      'goal': input.goal.name,
      'kcal_target': profile.kcalTarget,
      'protein_g': profile.proteinG,
      'carbs_g': profile.carbsG,
      'fat_g': profile.fatG,
    });
    return unit;
  });

  @override
  Future<Result<Unit>> setShareMode(String shareMode) => _guard((uid) async {
    await _client
        .from('profiles')
        .update({'share_mode': shareMode})
        .eq('id', uid);
    return unit;
  });

  @override
  Future<Result<Unit>> deleteAccount() => _guard((_) async {
    await _client.rpc<void>('delete_my_account');
    // The user no longer exists server-side; signOut() defaults to local scope.
    await _client.auth.signOut();
    return unit;
  });

  Future<Result<T>> _guard<T>(Future<T> Function(String uid) run) async {
    final uid = _client.auth.currentUser?.id;
    if (uid == null) {
      return const Failure('Not signed in');
    }
    try {
      return Success(await run(uid));
    } on PostgrestException catch (e) {
      return Failure(e.message);
    } on AuthException catch (e) {
      return Failure(e.message);
    } on Exception {
      return const Failure('Network error. Try again.');
    }
  }
}

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) => Env.hasSupabase
    ? SupabaseProfileRepository(Supabase.instance.client)
    : const FixtureProfileRepository();

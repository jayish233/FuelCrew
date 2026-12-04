import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/profile/data/profile_repository.dart';
import 'package:fuelcrew/features/profile/domain/user_profile.dart';
import 'package:fuelcrew/features/profile/presentation/profile_controller.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';

final class _FakeProfiles implements ProfileRepository {
  String? failWith;
  UserProfile? saved;
  String? shareMode;

  @override
  Future<Result<UserProfile>> load() => const FixtureProfileRepository().load();

  @override
  Future<Result<Unit>> deleteAccount() async => const Success(unit);

  @override
  Future<Result<Unit>> saveOnboarding(
    UserProfile profile,
    NutritionInput input,
  ) async {
    if (failWith case final message?) {
      return Failure(message);
    }
    saved = profile;
    return const Success(unit);
  }

  @override
  Future<Result<Unit>> setShareMode(String shareMode) async {
    if (failWith case final message?) {
      return Failure(message);
    }
    this.shareMode = shareMode;
    return const Success(unit);
  }
}

const _input = NutritionInput(
  sex: Sex.female,
  ageYears: 30,
  heightCm: 162,
  weightKg: 58.5,
  activity: ActivityLevel.light,
  goal: Goal.maintain,
);

void main() {
  late _FakeProfiles repo;
  late ProviderContainer container;

  setUp(() async {
    repo = _FakeProfiles();
    container =
        ProviderContainer(
            overrides: [profileRepositoryProvider.overrideWithValue(repo)],
          )
          // Watch state rather than `.future`: the first build waits for the session.
          ..listen(profileControllerProvider, (_, _) {});
    await pumpEventQueue();
    expect(container.read(profileControllerProvider).hasValue, isTrue);
  });

  tearDown(() => container.dispose());

  ProfileController notifier() =>
      container.read(profileControllerProvider.notifier);
  UserProfile current() => container.read(profileControllerProvider).value!;

  test('onboarding save stores targets, stats and keeps share mode', () async {
    final targets = calculateTargets(_input);
    final message = await notifier().saveOnboarding(
      name: 'Asha',
      input: _input,
      targets: targets,
    );

    expect(message, isNull);
    expect(repo.saved, current());
    expect(current().displayName, 'Asha');
    expect(current().kcalTarget, targets.kcal);
    expect(current().heightCm, 162);
    expect(current().weightKg, 58.5);
    expect(current().goal, 'maintain');
    expect(current().shareMode, 'full');
  });

  test(
    'failed onboarding save returns the message and changes nothing',
    () async {
      final before = current();
      repo.failWith = 'Network error. Try again.';

      final message = await notifier().saveOnboarding(
        name: 'Asha',
        input: _input,
        targets: calculateTargets(_input),
      );

      expect(message, 'Network error. Try again.');
      expect(current(), before);
    },
  );

  test('share mode flips, and reverts when the write fails', () async {
    expect(await notifier().setShareMode('summary'), isNull);
    expect(current().shareMode, 'summary');
    expect(repo.shareMode, 'summary');

    repo.failWith = 'Network error. Try again.';
    expect(await notifier().setShareMode('full'), 'Network error. Try again.');
    expect(current().shareMode, 'summary');
  });
}

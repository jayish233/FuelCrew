// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_reminders_sheet.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// This device's meal reminders.

@ProviderFor(MealReminders)
final mealRemindersProvider = MealRemindersProvider._();

/// This device's meal reminders.
final class MealRemindersProvider
    extends $AsyncNotifierProvider<MealReminders, List<MealReminder>> {
  /// This device's meal reminders.
  MealRemindersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mealRemindersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mealRemindersHash();

  @$internal
  @override
  MealReminders create() => MealReminders();
}

String _$mealRemindersHash() => r'742d34e7c663875a9acc3cb9804c72511795c680';

/// This device's meal reminders.

abstract class _$MealReminders extends $AsyncNotifier<List<MealReminder>> {
  FutureOr<List<MealReminder>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<MealReminder>>, List<MealReminder>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<MealReminder>>, List<MealReminder>>,
              AsyncValue<List<MealReminder>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

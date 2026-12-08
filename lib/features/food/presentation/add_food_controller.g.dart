// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_food_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AddFoodController)
final addFoodControllerProvider = AddFoodControllerFamily._();

final class AddFoodControllerProvider
    extends $NotifierProvider<AddFoodController, AddFoodState> {
  AddFoodControllerProvider._({
    required AddFoodControllerFamily super.from,
    required MealType super.argument,
  }) : super(
         retry: null,
         name: r'addFoodControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$addFoodControllerHash();

  @override
  String toString() {
    return r'addFoodControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AddFoodController create() => AddFoodController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AddFoodState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AddFoodState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AddFoodControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$addFoodControllerHash() => r'09dee917ac81eda65c61084c40ad13d3a45a15e0';

final class AddFoodControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AddFoodController,
          AddFoodState,
          AddFoodState,
          AddFoodState,
          MealType
        > {
  AddFoodControllerFamily._()
    : super(
        retry: null,
        name: r'addFoodControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AddFoodControllerProvider call(MealType meal) =>
      AddFoodControllerProvider._(argument: meal, from: this);

  @override
  String toString() => r'addFoodControllerProvider';
}

abstract class _$AddFoodController extends $Notifier<AddFoodState> {
  late final _$args = ref.$arg as MealType;
  MealType get meal => _$args;

  AddFoodState build(MealType meal);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AddFoodState, AddFoodState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AddFoodState, AddFoodState>,
              AddFoodState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

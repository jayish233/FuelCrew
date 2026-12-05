// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crew_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The signed-in user's crew; `null` data means they are not in one yet.

@ProviderFor(CrewController)
final crewControllerProvider = CrewControllerProvider._();

/// The signed-in user's crew; `null` data means they are not in one yet.
final class CrewControllerProvider
    extends $AsyncNotifierProvider<CrewController, CrewSnapshot?> {
  /// The signed-in user's crew; `null` data means they are not in one yet.
  CrewControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crewControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crewControllerHash();

  @$internal
  @override
  CrewController create() => CrewController();
}

String _$crewControllerHash() => r'2e0d8dbddfaf11e4dc5fa6fc35d70f7e67e72625';

/// The signed-in user's crew; `null` data means they are not in one yet.

abstract class _$CrewController extends $AsyncNotifier<CrewSnapshot?> {
  FutureOr<CrewSnapshot?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<CrewSnapshot?>, CrewSnapshot?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CrewSnapshot?>, CrewSnapshot?>,
              AsyncValue<CrewSnapshot?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

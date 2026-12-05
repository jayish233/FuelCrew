// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The selected Week / Month / All tab.

@ProviderFor(ProgressController)
final progressControllerProvider = ProgressControllerProvider._();

/// The selected Week / Month / All tab.
final class ProgressControllerProvider
    extends $NotifierProvider<ProgressController, ProgressRange> {
  /// The selected Week / Month / All tab.
  ProgressControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'progressControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$progressControllerHash();

  @$internal
  @override
  ProgressController create() => ProgressController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProgressRange value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProgressRange>(value),
    );
  }
}

String _$progressControllerHash() =>
    r'd8b99e0844a0f21abcd8c71db4d5dcd923605b2a';

/// The selected Week / Month / All tab.

abstract class _$ProgressController extends $Notifier<ProgressRange> {
  ProgressRange build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ProgressRange, ProgressRange>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ProgressRange, ProgressRange>,
              ProgressRange,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// One range's charts. Reloads on sign-in / sign-out, pull-to-refresh and
/// after a weigh-in.

@ProviderFor(progressSnapshot)
final progressSnapshotProvider = ProgressSnapshotFamily._();

/// One range's charts. Reloads on sign-in / sign-out, pull-to-refresh and
/// after a weigh-in.

final class ProgressSnapshotProvider
    extends
        $FunctionalProvider<
          AsyncValue<ProgressSnapshot>,
          ProgressSnapshot,
          FutureOr<ProgressSnapshot>
        >
    with $FutureModifier<ProgressSnapshot>, $FutureProvider<ProgressSnapshot> {
  /// One range's charts. Reloads on sign-in / sign-out, pull-to-refresh and
  /// after a weigh-in.
  ProgressSnapshotProvider._({
    required ProgressSnapshotFamily super.from,
    required ProgressRange super.argument,
  }) : super(
         retry: null,
         name: r'progressSnapshotProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$progressSnapshotHash();

  @override
  String toString() {
    return r'progressSnapshotProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ProgressSnapshot> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ProgressSnapshot> create(Ref ref) {
    final argument = this.argument as ProgressRange;
    return progressSnapshot(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ProgressSnapshotProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$progressSnapshotHash() => r'7dddc30b2996912c32ea33156bb0dafdf6264179';

/// One range's charts. Reloads on sign-in / sign-out, pull-to-refresh and
/// after a weigh-in.

final class ProgressSnapshotFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ProgressSnapshot>, ProgressRange> {
  ProgressSnapshotFamily._()
    : super(
        retry: null,
        name: r'progressSnapshotProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One range's charts. Reloads on sign-in / sign-out, pull-to-refresh and
  /// after a weigh-in.

  ProgressSnapshotProvider call(ProgressRange range) =>
      ProgressSnapshotProvider._(argument: range, from: this);

  @override
  String toString() => r'progressSnapshotProvider';
}

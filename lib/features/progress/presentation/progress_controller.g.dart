// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProgressController)
final progressControllerProvider = ProgressControllerProvider._();

final class ProgressControllerProvider
    extends $NotifierProvider<ProgressController, ProgressRange> {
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
    r'deb6dc8e0a2b31b1aa79237aa187bfba6a1d1c59';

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

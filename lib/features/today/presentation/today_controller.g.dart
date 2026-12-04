// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TodayController)
final todayControllerProvider = TodayControllerProvider._();

final class TodayControllerProvider
    extends $NotifierProvider<TodayController, TodayData> {
  TodayControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todayControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todayControllerHash();

  @$internal
  @override
  TodayController create() => TodayController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TodayData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TodayData>(value),
    );
  }
}

String _$todayControllerHash() => r'003496cad96bd798602f0c6be0e6b2fdd0d9c311';

abstract class _$TodayController extends $Notifier<TodayData> {
  TodayData build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TodayData, TodayData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TodayData, TodayData>,
              TodayData,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

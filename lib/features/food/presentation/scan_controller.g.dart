// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scan_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ScanController)
final scanControllerProvider = ScanControllerProvider._();

final class ScanControllerProvider
    extends $NotifierProvider<ScanController, List<ScanItem>> {
  ScanControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scanControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$scanControllerHash();

  @$internal
  @override
  ScanController create() => ScanController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<ScanItem> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<ScanItem>>(value),
    );
  }
}

String _$scanControllerHash() => r'0abc9e907f47804f3f1c18b17a1067b84d6c1ef8';

abstract class _$ScanController extends $Notifier<List<ScanItem>> {
  List<ScanItem> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<ScanItem>, List<ScanItem>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<ScanItem>, List<ScanItem>>,
              List<ScanItem>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

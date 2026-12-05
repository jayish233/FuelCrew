// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crew_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(crewRepository)
final crewRepositoryProvider = CrewRepositoryProvider._();

final class CrewRepositoryProvider
    extends $FunctionalProvider<CrewRepository, CrewRepository, CrewRepository>
    with $Provider<CrewRepository> {
  CrewRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'crewRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$crewRepositoryHash();

  @$internal
  @override
  $ProviderElement<CrewRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CrewRepository create(Ref ref) {
    return crewRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CrewRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CrewRepository>(value),
    );
  }
}

String _$crewRepositoryHash() => r'379815a4c89e03077393488eb93835fff1f5024b';

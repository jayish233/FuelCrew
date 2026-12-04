// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crew_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Fixture seam. Claude Code replaces this body with crew queries and nudges.

@ProviderFor(crewRepository)
final crewRepositoryProvider = CrewRepositoryProvider._();

/// Fixture seam. Claude Code replaces this body with crew queries and nudges.

final class CrewRepositoryProvider
    extends $FunctionalProvider<CrewRepository, CrewRepository, CrewRepository>
    with $Provider<CrewRepository> {
  /// Fixture seam. Claude Code replaces this body with crew queries and nudges.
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

String _$crewRepositoryHash() => r'f5d2ea00738be76e24d70aeadc25095f8ad4167d';

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CatalogViewModeNotifier)
final catalogViewModeProvider = CatalogViewModeNotifierProvider._();

final class CatalogViewModeNotifierProvider
    extends $NotifierProvider<CatalogViewModeNotifier, CatalogViewMode> {
  CatalogViewModeNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'catalogViewModeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$catalogViewModeNotifierHash();

  @$internal
  @override
  CatalogViewModeNotifier create() => CatalogViewModeNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CatalogViewMode value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CatalogViewMode>(value),
    );
  }
}

String _$catalogViewModeNotifierHash() =>
    r'd14f6ceb70f462eb5dfe3a70ded3c5591d728972';

abstract class _$CatalogViewModeNotifier extends $Notifier<CatalogViewMode> {
  CatalogViewMode build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CatalogViewMode, CatalogViewMode>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CatalogViewMode, CatalogViewMode>,
              CatalogViewMode,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(CatalogSearchNotifier)
final catalogSearchProvider = CatalogSearchNotifierProvider._();

final class CatalogSearchNotifierProvider
    extends $NotifierProvider<CatalogSearchNotifier, String> {
  CatalogSearchNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'catalogSearchProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$catalogSearchNotifierHash();

  @$internal
  @override
  CatalogSearchNotifier create() => CatalogSearchNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$catalogSearchNotifierHash() =>
    r'ded9de8493d4f83ea6a22e09086b181a69e08947';

abstract class _$CatalogSearchNotifier extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(filteredCatalogPlants)
final filteredCatalogPlantsProvider = FilteredCatalogPlantsProvider._();

final class FilteredCatalogPlantsProvider
    extends
        $FunctionalProvider<
          List<CatalogPlant>,
          List<CatalogPlant>,
          List<CatalogPlant>
        >
    with $Provider<List<CatalogPlant>> {
  FilteredCatalogPlantsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredCatalogPlantsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredCatalogPlantsHash();

  @$internal
  @override
  $ProviderElement<List<CatalogPlant>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<CatalogPlant> create(Ref ref) {
    return filteredCatalogPlants(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<CatalogPlant> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<CatalogPlant>>(value),
    );
  }
}

String _$filteredCatalogPlantsHash() =>
    r'b4a1f7803fe4b88062a34338eefd52f6986d9375';

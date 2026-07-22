// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'garden_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(gardenRepository)
final gardenRepositoryProvider = GardenRepositoryProvider._();

final class GardenRepositoryProvider
    extends
        $FunctionalProvider<
          GardenRepository,
          GardenRepository,
          GardenRepository
        >
    with $Provider<GardenRepository> {
  GardenRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gardenRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gardenRepositoryHash();

  @$internal
  @override
  $ProviderElement<GardenRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GardenRepository create(Ref ref) {
    return gardenRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GardenRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GardenRepository>(value),
    );
  }
}

String _$gardenRepositoryHash() => r'654c9d81f5ca0dcfa3bea58dc4bd2de5eb7e8fae';

@ProviderFor(myPlants)
final myPlantsProvider = MyPlantsProvider._();

final class MyPlantsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Plant>>,
          List<Plant>,
          FutureOr<List<Plant>>
        >
    with $FutureModifier<List<Plant>>, $FutureProvider<List<Plant>> {
  MyPlantsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myPlantsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myPlantsHash();

  @$internal
  @override
  $FutureProviderElement<List<Plant>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Plant>> create(Ref ref) {
    return myPlants(ref);
  }
}

String _$myPlantsHash() => r'657abe8595660b444d6678e6112c63cc02fad2af';

@ProviderFor(SelectedPlantId)
final selectedPlantIdProvider = SelectedPlantIdProvider._();

final class SelectedPlantIdProvider
    extends $NotifierProvider<SelectedPlantId, String> {
  SelectedPlantIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedPlantIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedPlantIdHash();

  @$internal
  @override
  SelectedPlantId create() => SelectedPlantId();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$selectedPlantIdHash() => r'81f1cec4d94285760452f57e17920930a8a72a99';

abstract class _$SelectedPlantId extends $Notifier<String> {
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

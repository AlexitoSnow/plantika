import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:plantika/features/catalog/domain/domain.dart';

part 'catalog_provider.g.dart';

const _source = 'assets/plants/';

const List<CatalogPlant> mockCatalogPlants = [
  CatalogPlant(
    id: 'pilea',
    name: 'Pilea',
    scientificName: 'Planta del Dinero',
    imageUrl: '${_source}pilea.webp',
    difficulty: .easy,
    locationType: 'Interior',
    light: 'Luz indirecta',
    watering: 'Cada 7 días',
    temperature: '15-24°C',
    humidity: 'Media',
    careInstructions: 'Girar periódicamente para un crecimiento simétrico.',
  ),
  CatalogPlant(
    id: 'monstera',
    name: 'Monstera',
    scientificName: 'Monstera deliciosa',
    imageUrl: '${_source}monstera_albo.webp',
    difficulty: .medium,
    locationType: 'Interior',
    light: 'Luz brillante indirecta',
    watering: 'Cada 7-10 días',
    temperature: '18-30°C',
    humidity: 'Alta',
    careInstructions: 'Limpiar las hojas con un paño húmedo.',
  ),
  CatalogPlant(
    id: 'orquidea',
    name: 'Orquídea',
    scientificName: 'Phalaenopsis',
    imageUrl: '${_source}orquidea_lila.webp',
    difficulty: .hard,
    locationType: 'Interior',
    light: 'Luz parcial',
    watering: 'Cada 10-14 días',
    temperature: '18-25°C',
    humidity: 'Alta',
    careInstructions: 'Regar sumergiendo la maceta 10 minutos.',
  ),
  CatalogPlant(
    id: 'enturio',
    name: 'Enturio',
    scientificName: 'Anthurium andraeanum',
    imageUrl: '${_source}enturio.webp',
    difficulty: .medium,
    locationType: 'Interior',
    light: 'Luz brillante filtrada',
    watering: 'Cada 5-7 días',
    temperature: '20-28°C',
    humidity: 'Alta',
    careInstructions: 'Mantener el sustrato húmedo sin encharcar.',
  ),
  CatalogPlant(
    id: 'pothos',
    name: 'Pothos',
    scientificName: 'Epipremnum aureum',
    imageUrl: '${_source}pothos.webp',
    difficulty: .easy,
    locationType: 'Interior',
    light: 'Luz baja a brillante',
    watering: 'Cada 7-10 días',
    temperature: '15-26°C',
    humidity: 'Media',
    careInstructions: 'Muy resistente. Dejar secar la capa superior de tierra.',
  ),
  CatalogPlant(
    id: 'cactus',
    name: 'Cactus',
    scientificName: 'Cactaceae',
    imageUrl: '${_source}cactus.webp',
    difficulty: .easy,
    locationType: 'Exterior / Sol',
    light: 'Sol directo',
    watering: 'Cada 14-21 días',
    temperature: '18-35°C',
    humidity: 'Baja',
    careInstructions: 'Necesita pleno sol y riego mínimo.',
  ),
];

@riverpod
class CatalogViewModeNotifier extends _$CatalogViewModeNotifier {
  @override
  CatalogViewMode build() {
    return CatalogViewMode.list;
  }

  void setMode(CatalogViewMode mode) {
    state = mode;
  }
}

@riverpod
class CatalogSearchNotifier extends _$CatalogSearchNotifier {
  @override
  String build() {
    return '';
  }

  void setSearch(String query) {
    state = query;
  }
}

@riverpod
List<CatalogPlant> filteredCatalogPlants(Ref ref) {
  final query = ref.watch(catalogSearchProvider).toLowerCase();
  if (query.isEmpty) return mockCatalogPlants;

  return mockCatalogPlants.where((p) {
    return p.name.toLowerCase().contains(query) ||
        p.scientificName.toLowerCase().contains(query);
  }).toList();
}

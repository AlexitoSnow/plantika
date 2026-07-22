enum CatalogViewMode {
  list,
  grid,
}

enum PlantDifficulty {
  easy,
  medium,
  hard,
}

class CatalogPlant {
  final String id;
  final String name;
  final String scientificName;
  final String imageUrl;
  final PlantDifficulty difficulty;
  final String locationType;
  final String light;
  final String watering;
  final String temperature;
  final String humidity;
  final String careInstructions;

  const CatalogPlant({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.imageUrl,
    required this.difficulty,
    required this.locationType,
    required this.light,
    required this.watering,
    required this.temperature,
    required this.humidity,
    required this.careInstructions,
  });

  String get difficultyLabel => switch (difficulty) {
        PlantDifficulty.easy => 'Fácil',
        PlantDifficulty.medium => 'Media',
        PlantDifficulty.hard => 'Difícil',
      };
}

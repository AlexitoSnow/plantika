class Plant {
  final String id;
  final String name;
  final String scientificName;
  final String imageUrl;
  final int healthPercentage;
  final String lightRequirement;
  final String temperature;
  final List<String> quickDiagnostics;
  final List<String> careRecommendations;

  const Plant({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.imageUrl,
    required this.healthPercentage,
    required this.lightRequirement,
    required this.temperature,
    required this.quickDiagnostics,
    required this.careRecommendations,
  });
}

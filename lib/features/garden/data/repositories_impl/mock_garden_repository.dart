import 'package:plantika/features/garden/domain/domain.dart';

class MockGardenRepository implements GardenRepository {
  @override
  Future<List<Plant>> getMyPlants() async {
    return const [
      Plant(
        id: 'pilea',
        name: 'Pilea',
        scientificName: 'Planta del Dinero chino',
        imageUrl: '🌱',
        healthPercentage: 71,
        lightRequirement: 'Luz indirecta brillante',
        temperature: '32°C',
        quickDiagnostics: [
          '💧 Riego amarillo? Estoy deshidratada',
          '☀️ Luz indirecta brillante recomendada',
          '🌡️ Temperatura óptima: 20-30°C',
        ],
        careRecommendations: [
          '💧 Riego ligero en 2 días',
          '🔄 Girar maceta para exposición uniforme',
        ],
      ),
      Plant(
        id: 'monstera',
        name: 'Monstera',
        scientificName: 'Monstera Deliciosa',
        imageUrl: '🌿',
        healthPercentage: 90,
        lightRequirement: 'Luz media indirecta',
        temperature: '25°C',
        quickDiagnostics: [
          '🌿 Hojas sanas y firmes',
          '☀️ Buena iluminación actual',
        ],
        careRecommendations: [
          '💧 Riego en 4 días',
          '🧼 Limpiar polvo de las hojas',
        ],
      ),
      Plant(
        id: 'orquidea',
        name: 'Orquídea',
        scientificName: 'Phalaenopsis',
        imageUrl: '🌸',
        healthPercentage: 85,
        lightRequirement: 'Luz filtrada',
        temperature: '22°C',
        quickDiagnostics: [
          '🌸 Floración en estado óptimo',
          '💧 Humedad ambiental adecuada',
        ],
        careRecommendations: [
          '💧 Pulverizar raíces en 3 días',
          '🌱 Aplicar fertilizante diluido',
        ],
      ),
    ];
  }
}

import 'package:plantika/features/garden/domain/domain.dart';

class MockGardenRepository implements GardenRepository {
  static const _source = 'assets/plants/';

  @override
  Future<List<Plant>> getMyPlants() async {
    return const [
      Plant(
        id: 'pilea',
        name: 'Pily',
        scientificName: 'Planta del Dinero chino',
        imageUrl: '${_source}pilea.webp',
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
        name: 'La monstruosa',
        scientificName: 'Monstera Deliciosa',
        imageUrl: '${_source}monstera.webp',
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
        name: 'Doña quídea',
        scientificName: 'Phalaenopsis',
        imageUrl: '${_source}orquidea.webp',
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

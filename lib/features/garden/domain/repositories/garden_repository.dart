import 'package:plantika/features/garden/domain/entities/plant.dart';

abstract class GardenRepository {
  Future<List<Plant>> getMyPlants();
}

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:plantika/features/garden/data/data.dart';
import 'package:plantika/features/garden/domain/domain.dart';

part 'garden_provider.g.dart';

@riverpod
GardenRepository gardenRepository(Ref ref) {
  return MockGardenRepository();
}

@riverpod
Future<List<Plant>> myPlants(Ref ref) async {
  final repository = ref.watch(gardenRepositoryProvider);
  return repository.getMyPlants();
}

@riverpod
class SelectedPlantId extends _$SelectedPlantId {
  @override
  String build() {
    return 'pilea';
  }

  void select(String id) {
    state = id;
  }
}

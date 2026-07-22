import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:plantika/features/initial_setup/domain/domain.dart';

part 'initial_setup_provider.g.dart';

@riverpod
class InitialSetupNotifier extends _$InitialSetupNotifier {
  @override
  InitialSetupState build() {
    return const InitialSetupState();
  }

  void togglePlant(String plantName) {
    final updated = Set<String>.from(state.selectedPlants);
    if (updated.contains(plantName)) {
      updated.remove(plantName);
    } else {
      updated.add(plantName);
    }
    state = state.copyWith(selectedPlants: updated);
  }

  void setWateringEnabled({required bool enabled}) {
    state = state.copyWith(wateringReminderEnabled: enabled);
  }

  void setWateringDays(double days) {
    state = state.copyWith(wateringDays: days);
  }

  void setFertilizerEnabled({required bool enabled}) {
    state = state.copyWith(fertilizerReminderEnabled: enabled);
  }

  void setFertilizerDays(double days) {
    state = state.copyWith(fertilizerDays: days);
  }
}

class InitialSetupState {
  final Set<String> selectedPlants;
  final bool wateringReminderEnabled;
  final double wateringDays;
  final bool fertilizerReminderEnabled;
  final double fertilizerDays;

  const InitialSetupState({
    this.selectedPlants = const {'Monstera', 'Orquídea'},
    this.wateringReminderEnabled = true,
    this.wateringDays = 3,
    this.fertilizerReminderEnabled = true,
    this.fertilizerDays = 14,
  });

  InitialSetupState copyWith({
    Set<String>? selectedPlants,
    bool? wateringReminderEnabled,
    double? wateringDays,
    bool? fertilizerReminderEnabled,
    double? fertilizerDays,
  }) {
    return InitialSetupState(
      selectedPlants: selectedPlants ?? this.selectedPlants,
      wateringReminderEnabled:
          wateringReminderEnabled ?? this.wateringReminderEnabled,
      wateringDays: wateringDays ?? this.wateringDays,
      fertilizerReminderEnabled:
          fertilizerReminderEnabled ?? this.fertilizerReminderEnabled,
      fertilizerDays: fertilizerDays ?? this.fertilizerDays,
    );
  }
}

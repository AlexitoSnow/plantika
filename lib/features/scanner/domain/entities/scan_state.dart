enum ScanStateStatus {
  initial,
  scanning,
  success,
}

class ScanState {
  final ScanStateStatus status;
  final int progress;
  final int compatibilityPercentage;
  final String plantName;

  const ScanState({
    this.status = ScanStateStatus.initial,
    this.progress = 0,
    this.compatibilityPercentage = 98,
    this.plantName = 'Cactus',
  });

  ScanState copyWith({
    ScanStateStatus? status,
    int? progress,
    int? compatibilityPercentage,
    String? plantName,
  }) {
    return ScanState(
      status: status ?? this.status,
      progress: progress ?? this.progress,
      compatibilityPercentage:
          compatibilityPercentage ?? this.compatibilityPercentage,
      plantName: plantName ?? this.plantName,
    );
  }
}

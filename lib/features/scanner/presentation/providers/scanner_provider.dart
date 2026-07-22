import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:plantika/features/scanner/domain/domain.dart';

part 'scanner_provider.g.dart';

@riverpod
class ScannerNotifier extends _$ScannerNotifier {
  @override
  ScanState build() {
    return const ScanState();
  }

  Future<void> startScan() async {
    state = state.copyWith(
      status: ScanStateStatus.scanning,
      progress: 0,
    );

    // Simulate progress animation over 3 seconds
    for (int i = 1; i <= 10; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      state = state.copyWith(progress: i * 10);
    }

    state = state.copyWith(
      status: ScanStateStatus.success,
      compatibilityPercentage: 98,
    );
  }

  void reset() {
    state = const ScanState();
  }
}

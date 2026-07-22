import 'package:dart_mappable/dart_mappable.dart';

part 'scanner_viewmodel.mapper.dart';

@MappableClass()
class ScannerViewModel with ScannerViewModelMappable {
  const ScannerViewModel({
    this.isLoading = false,
  });

  final bool isLoading;
}

import 'package:dart_mappable/dart_mappable.dart';

part 'initial_setup_viewmodel.mapper.dart';

@MappableClass()
class InitialSetupViewModel with InitialSetupViewModelMappable {
  const InitialSetupViewModel({
    this.isLoading = false,
  });

  final bool isLoading;
}

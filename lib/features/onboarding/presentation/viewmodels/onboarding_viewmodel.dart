import 'package:dart_mappable/dart_mappable.dart';

part 'onboarding_viewmodel.mapper.dart';

@MappableClass()
class OnboardingViewModel with OnboardingViewModelMappable {
  const OnboardingViewModel({
    this.isLoading = false,
  });

  final bool isLoading;
}

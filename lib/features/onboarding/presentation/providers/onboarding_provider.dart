import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../viewmodels/onboarding_viewmodel.dart';

part 'onboarding_provider.g.dart';

@riverpod
class Onboarding extends _$Onboarding {
  @override
  OnboardingViewModel build() {
    return const OnboardingViewModel();
  }

  // Add business logic methods here
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Onboarding)
final onboardingProvider = OnboardingProvider._();

final class OnboardingProvider
    extends $NotifierProvider<Onboarding, OnboardingViewModel> {
  OnboardingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'onboardingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$onboardingHash();

  @$internal
  @override
  Onboarding create() => Onboarding();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OnboardingViewModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OnboardingViewModel>(value),
    );
  }
}

String _$onboardingHash() => r'a0a995806bb8895583a496dac5f0a6651c3d01bd';

abstract class _$Onboarding extends $Notifier<OnboardingViewModel> {
  OnboardingViewModel build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<OnboardingViewModel, OnboardingViewModel>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<OnboardingViewModel, OnboardingViewModel>,
              OnboardingViewModel,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

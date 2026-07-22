// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'initial_setup_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InitialSetupNotifier)
final initialSetupProvider = InitialSetupNotifierProvider._();

final class InitialSetupNotifierProvider
    extends $NotifierProvider<InitialSetupNotifier, InitialSetupState> {
  InitialSetupNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'initialSetupProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$initialSetupNotifierHash();

  @$internal
  @override
  InitialSetupNotifier create() => InitialSetupNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InitialSetupState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InitialSetupState>(value),
    );
  }
}

String _$initialSetupNotifierHash() =>
    r'7ebc8d9f600e424a4d5bb86668c9d7852015cf70';

abstract class _$InitialSetupNotifier extends $Notifier<InitialSetupState> {
  InitialSetupState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<InitialSetupState, InitialSetupState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<InitialSetupState, InitialSetupState>,
              InitialSetupState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

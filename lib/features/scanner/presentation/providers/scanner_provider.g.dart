// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scanner_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ScannerNotifier)
final scannerProvider = ScannerNotifierProvider._();

final class ScannerNotifierProvider
    extends $NotifierProvider<ScannerNotifier, ScanState> {
  ScannerNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scannerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$scannerNotifierHash();

  @$internal
  @override
  ScannerNotifier create() => ScannerNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ScanState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ScanState>(value),
    );
  }
}

String _$scannerNotifierHash() => r'036e05559866a322400e20d8a4081c68918b0933';

abstract class _$ScannerNotifier extends $Notifier<ScanState> {
  ScanState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ScanState, ScanState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ScanState, ScanState>,
              ScanState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

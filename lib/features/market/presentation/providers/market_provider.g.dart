// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'market_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(marketProducts)
final marketProductsProvider = MarketProductsProvider._();

final class MarketProductsProvider
    extends
        $FunctionalProvider<
          List<MarketProduct>,
          List<MarketProduct>,
          List<MarketProduct>
        >
    with $Provider<List<MarketProduct>> {
  MarketProductsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'marketProductsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$marketProductsHash();

  @$internal
  @override
  $ProviderElement<List<MarketProduct>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<MarketProduct> create(Ref ref) {
    return marketProducts(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<MarketProduct> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<MarketProduct>>(value),
    );
  }
}

String _$marketProductsHash() => r'e476f98730f70a5fc58f6d5e949ff67b6835e5c0';

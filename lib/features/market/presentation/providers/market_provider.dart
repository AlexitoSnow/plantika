import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:plantika/features/market/domain/domain.dart';

part 'market_provider.g.dart';

const _source = 'assets/plants/';

const List<MarketProduct> mockMarketProducts = [
  MarketProduct(
    id: 'monstera_albo',
    title: 'Monstera Albo',
    sellerName: 'NaturalShop',
    price: 45.0,
    rating: 4.9,
    shippingInfo: 'Envío \$3',
    badgeText: 'Comisión 8%',
    imageUrl: '${_source}monstera_albo.webp',
  ),
  MarketProduct(
    id: 'cactus_set',
    title: 'Cactus Set x3',
    sellerName: 'CactusWorld',
    price: 18.0,
    rating: 4.7,
    shippingInfo: 'Envío gratis',
    badgeText: 'Venta directa',
    imageUrl: '${_source}cactus.webp',
  ),
  MarketProduct(
    id: 'orquidea_lila',
    title: 'Orquídea Lila',
    sellerName: 'Orquídea Lila',
    price: 32.0,
    rating: 5.0,
    shippingInfo: 'Envío \$4',
    badgeText: 'Comisión 10%',
    imageUrl: '${_source}orquidea_lila.webp',
  ),
  MarketProduct(
    id: 'pothos_dorado',
    title: 'Pothos Dorado',
    sellerName: 'PlantStore',
    price: 12.0,
    rating: 4.8,
    shippingInfo: 'Envío gratis',
    badgeText: 'Venta directa',
    imageUrl: '${_source}pothos_dorado.webp',
  ),
  MarketProduct(
    id: 'fungicida_org',
    title: 'Fungicida Orgánico',
    sellerName: 'BioJardín',
    price: 15.0,
    rating: 4.9,
    shippingInfo: 'Envío \$2',
    badgeText: 'Tratamiento',
    imageUrl: '${_source}fungicida_organico.webp',
  ),
  MarketProduct(
    id: 'tierra_prep',
    title: 'Tierra Preparada 5kg',
    sellerName: 'EcoSustrato',
    price: 10.0,
    rating: 4.8,
    shippingInfo: 'Envío gratis',
    badgeText: 'Nutrición',
    imageUrl: '${_source}tierra_preparada.webp',
  ),
];

@riverpod
List<MarketProduct> marketProducts(Ref ref) {
  return mockMarketProducts;
}

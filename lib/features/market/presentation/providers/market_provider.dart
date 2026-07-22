import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:plantika/features/market/domain/domain.dart';

part 'market_provider.g.dart';

const List<MarketProduct> mockMarketProducts = [
  MarketProduct(
    id: 'monstera_albo',
    title: 'Monstera Albo',
    sellerName: 'NaturalShop',
    price: 45.0,
    rating: 4.9,
    shippingInfo: 'Envío \$3',
    badgeText: 'Comisión 8%',
    imageEmoji: '🪴',
  ),
  MarketProduct(
    id: 'cactus_set',
    title: 'Cactus Set x3',
    sellerName: 'CactusWorld',
    price: 18.0,
    rating: 4.7,
    shippingInfo: 'Envío gratis',
    badgeText: 'Venta directa',
    imageEmoji: '🌵',
  ),
  MarketProduct(
    id: 'orquidea_lila',
    title: 'Orquídea Lila',
    sellerName: 'OrquideasMx',
    price: 32.0,
    rating: 5.0,
    shippingInfo: 'Envío \$4',
    badgeText: 'Comisión 10%',
    imageEmoji: '🌸',
  ),
  MarketProduct(
    id: 'pothos_dorado',
    title: 'Pothos Dorado',
    sellerName: 'PlantStore',
    price: 12.0,
    rating: 4.8,
    shippingInfo: 'Envío gratis',
    badgeText: 'Venta directa',
    imageEmoji: '🌿',
  ),
  MarketProduct(
    id: 'fungicida_org',
    title: 'Fungicida Orgánico',
    sellerName: 'BioJardín',
    price: 15.0,
    rating: 4.9,
    shippingInfo: 'Envío \$2',
    badgeText: 'Tratamiento',
    imageEmoji: '🧪',
  ),
  MarketProduct(
    id: 'tierra_prep',
    title: 'Tierra Preparada 5kg',
    sellerName: 'EcoSustrato',
    price: 10.0,
    rating: 4.8,
    shippingInfo: 'Envío gratis',
    badgeText: 'Nutrición',
    imageEmoji: '🪴',
  ),
];

@riverpod
List<MarketProduct> marketProducts(Ref ref) {
  return mockMarketProducts;
}

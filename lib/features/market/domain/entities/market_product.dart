class MarketProduct {
  final String id;
  final String title;
  final String sellerName;
  final double price;
  final double rating;
  final String shippingInfo;
  final String badgeText;
  final String imageEmoji;

  const MarketProduct({
    required this.id,
    required this.title,
    required this.sellerName,
    required this.price,
    required this.rating,
    required this.shippingInfo,
    required this.badgeText,
    required this.imageEmoji,
  });
}

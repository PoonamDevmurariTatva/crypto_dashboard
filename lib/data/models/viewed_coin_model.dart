/// Model for storing viewed coins in local storage
class ViewedCoinModel {
  final String id;
  final String name;
  final String symbol;
  final String image;
  final double price;
  final double? priceChange24h;
  final DateTime viewedAt;

  ViewedCoinModel({
    required this.id,
    required this.name,
    required this.symbol,
    required this.image,
    required this.price,
    this.priceChange24h,
    required this.viewedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'symbol': symbol,
      'image': image,
      'price': price,
      'priceChange24h': priceChange24h,
      'viewedAt': viewedAt.toIso8601String(),
    };
  }

  factory ViewedCoinModel.fromJson(Map<String, dynamic> json) {
    return ViewedCoinModel(
      id: json['id'] as String,
      name: json['name'] as String,
      symbol: json['symbol'] as String,
      image: json['image'] as String,
      price: (json['price'] as num).toDouble(),
      priceChange24h: (json['priceChange24h'] as num?)?.toDouble(),
      viewedAt: DateTime.parse(json['viewedAt'] as String),
    );
  }
}


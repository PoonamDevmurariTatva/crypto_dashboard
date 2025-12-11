import 'package:equatable/equatable.dart';

/// Model for cryptocurrency market data from CoinGecko API
class CryptoMarketModel extends Equatable {
  final String id;
  final String symbol;
  final String name;
  final String image;
  final double currentPrice;
  final double? priceChange24h;
  final double? priceChangePercentage24h;
  final double? priceChangePercentage7d;
  final double? priceChangePercentage14d;
  final double? priceChangePercentage30d;
  final double? priceChangePercentage60d;
  final double? priceChangePercentage200d;
  final double? priceChangePercentage1y;
  final double? marketCap;
  final int? marketCapRank;
  final double? totalVolume;
  final double? high24h;
  final double? low24h;

  const CryptoMarketModel({
    required this.id,
    required this.symbol,
    required this.name,
    required this.image,
    required this.currentPrice,
    this.priceChange24h,
    this.priceChangePercentage24h,
    this.priceChangePercentage7d,
    this.priceChangePercentage14d,
    this.priceChangePercentage30d,
    this.priceChangePercentage60d,
    this.priceChangePercentage200d,
    this.priceChangePercentage1y,
    this.marketCap,
    this.marketCapRank,
    this.totalVolume,
    this.high24h,
    this.low24h,
  });

  factory CryptoMarketModel.fromJson(Map<String, dynamic> json) {
    return CryptoMarketModel(
      id: json['id'] as String? ?? '',
      symbol: json['symbol'] as String? ?? '',
      name: json['name'] as String? ?? '',
      image: json['image'] as String? ?? '',
      currentPrice: (json['current_price'] as num?)?.toDouble() ?? 0.0,
      priceChange24h: (json['price_change_24h'] as num?)?.toDouble(),
      priceChangePercentage24h: (json['price_change_percentage_24h'] as num?)
          ?.toDouble(),
      priceChangePercentage7d: (json['price_change_percentage_7d'] as num?)
          ?.toDouble(),
      priceChangePercentage14d: (json['price_change_percentage_14d'] as num?)
          ?.toDouble(),
      priceChangePercentage30d: (json['price_change_percentage_30d'] as num?)
          ?.toDouble(),
      priceChangePercentage60d: (json['price_change_percentage_60d'] as num?)
          ?.toDouble(),
      priceChangePercentage200d: (json['price_change_percentage_200d'] as num?)
          ?.toDouble(),
      priceChangePercentage1y: (json['price_change_percentage_1y'] as num?)
          ?.toDouble(),
      marketCap: (json['market_cap'] as num?)?.toDouble(),
      marketCapRank: json['market_cap_rank'] as int?,
      totalVolume: (json['total_volume'] as num?)?.toDouble(),
      high24h: (json['high_24h'] as num?)?.toDouble(),
      low24h: (json['low_24h'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'symbol': symbol,
      'name': name,
      'image': image,
      'current_price': currentPrice,
      'price_change_24h': priceChange24h,
      'price_change_percentage_24h': priceChangePercentage24h,
      'price_change_percentage_7d': priceChangePercentage7d,
      'price_change_percentage_14d': priceChangePercentage14d,
      'price_change_percentage_30d': priceChangePercentage30d,
      'price_change_percentage_60d': priceChangePercentage60d,
      'price_change_percentage_200d': priceChangePercentage200d,
      'price_change_percentage_1y': priceChangePercentage1y,
      'market_cap': marketCap,
      'market_cap_rank': marketCapRank,
      'total_volume': totalVolume,
      'high_24h': high24h,
      'low_24h': low24h,
    };
  }

  @override
  List<Object?> get props => [
    id,
    symbol,
    name,
    image,
    currentPrice,
    priceChange24h,
    priceChangePercentage24h,
    priceChangePercentage7d,
    priceChangePercentage14d,
    priceChangePercentage30d,
    priceChangePercentage60d,
    priceChangePercentage200d,
    priceChangePercentage1y,
    marketCap,
    marketCapRank,
    totalVolume,
    high24h,
    low24h,
  ];
}

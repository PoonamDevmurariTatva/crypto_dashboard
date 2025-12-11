import 'package:equatable/equatable.dart';

/// Domain entity for detailed cryptocurrency information
class CryptoDetail extends Equatable {
  final String id;
  final String symbol;
  final String name;
  final String image;
  final String? description;
  final double currentPrice;
  final double? priceChange24h;
  final double? priceChangePercentage24h;
  final double? priceChangePercentage7d;
  final double? priceChangePercentage30d;
  final double? marketCap;
  final int? marketCapRank;
  final double? totalVolume;
  final double? high24h;
  final double? low24h;

  const CryptoDetail({
    required this.id,
    required this.symbol,
    required this.name,
    required this.image,
    this.description,
    required this.currentPrice,
    this.priceChange24h,
    this.priceChangePercentage24h,
    this.priceChangePercentage7d,
    this.priceChangePercentage30d,
    this.marketCap,
    this.marketCapRank,
    this.totalVolume,
    this.high24h,
    this.low24h,
  });

  /// Computes volatility score: (|7d Change| + |30d Change|)/2
  double get volatilityScore {
    final change7d = priceChangePercentage7d ?? 0.0;
    final change30d = priceChangePercentage30d ?? 0.0;
    return (change7d.abs() + change30d.abs()) / 2;
  }

  @override
  List<Object?> get props => [
        id,
        symbol,
        name,
        image,
        description,
        currentPrice,
        priceChange24h,
        priceChangePercentage24h,
        priceChangePercentage7d,
        priceChangePercentage30d,
        marketCap,
        marketCapRank,
        totalVolume,
        high24h,
        low24h,
      ];
}


import 'package:equatable/equatable.dart';

/// Domain entity for cryptocurrency market data
class CryptoMarket extends Equatable {
  final String id;
  final String symbol;
  final String name;
  final String image;
  final double currentPrice;
  final double? priceChange24h;
  final double? priceChangePercentage24h;

  const CryptoMarket({
    required this.id,
    required this.symbol,
    required this.name,
    required this.image,
    required this.currentPrice,
    this.priceChange24h,
    this.priceChangePercentage24h,
  });

  @override
  List<Object?> get props => [
        id,
        symbol,
        name,
        image,
        currentPrice,
        priceChange24h,
        priceChangePercentage24h,
      ];
}


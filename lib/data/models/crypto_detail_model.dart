import 'package:equatable/equatable.dart';

/// Model for detailed cryptocurrency information from CoinGecko API
class CryptoDetailModel extends Equatable {
  final String id;
  final String symbol;
  final String name;
  final String image;
  final String? description;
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
  final double? circulatingSupply;
  final double? totalSupply;
  final double? ath;
  final double? athChangePercentage;
  final double? atl;
  final double? atlChangePercentage;
  final List<String> categories;
  final String? homepageUrl;
  final String? whitepaperUrl;
  final List<double> sparkline7d;

  const CryptoDetailModel({
    required this.id,
    required this.symbol,
    required this.name,
    required this.image,
    this.description,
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
    this.circulatingSupply,
    this.totalSupply,
    this.ath,
    this.athChangePercentage,
    this.atl,
    this.atlChangePercentage,
    this.categories = const [],
    this.homepageUrl,
    this.whitepaperUrl,
    this.sparkline7d = const [],
  });

  factory CryptoDetailModel.fromJson(Map<String, dynamic> json) {
    final marketData = json['market_data'] as Map<String, dynamic>? ?? {};
    final description = json['description'] as Map<String, dynamic>?;
    final links = json['links'] as Map<String, dynamic>?;
    final homepage = (links?['homepage'] as List?)?.cast<String>() ?? const [];
    final whitepaper = links?['whitepaper'] as String?;
    final categories = (json['categories'] as List?)?.cast<String>() ?? const [];
    final sparklinePrices = (marketData['sparkline_7d']?['price'] as List?)
            ?.map((e) => (e as num).toDouble())
            .toList() ??
        const [];

    return CryptoDetailModel(
      id: json['id'] as String? ?? '',
      symbol: json['symbol'] as String? ?? '',
      name: json['name'] as String? ?? '',
      image: json['image']?['large'] as String? ?? json['image'] as String? ?? '',
      description: description?['en'] as String?,
      currentPrice: (marketData['current_price']?['usd'] as num?)?.toDouble() ?? 0.0,
      priceChange24h: (marketData['price_change_24h'] as num?)?.toDouble(),
      priceChangePercentage24h:
          (marketData['price_change_percentage_24h'] as num?)?.toDouble(),
      priceChangePercentage7d:
          (marketData['price_change_percentage_7d'] as num?)?.toDouble(),
      priceChangePercentage14d:
          (marketData['price_change_percentage_14d'] as num?)?.toDouble(),
      priceChangePercentage30d:
          (marketData['price_change_percentage_30d'] as num?)?.toDouble(),
priceChangePercentage60d:
          (marketData['price_change_percentage_60d'] as num?)?.toDouble(),
priceChangePercentage200d:
          (marketData['price_change_percentage_200d'] as num?)?.toDouble(),
priceChangePercentage1y:
          (marketData['price_change_percentage_1y'] as num?)?.toDouble(),
      marketCap: (marketData['market_cap']?['usd'] as num?)?.toDouble(),
      marketCapRank: marketData['market_cap_rank'] as int?,
      totalVolume: (marketData['total_volume']?['usd'] as num?)?.toDouble(),
      high24h: (marketData['high_24h']?['usd'] as num?)?.toDouble(),
      low24h: (marketData['low_24h']?['usd'] as num?)?.toDouble(),
      circulatingSupply:
          (marketData['circulating_supply'] as num?)?.toDouble(),
      totalSupply: (marketData['total_supply'] as num?)?.toDouble(),
      ath: (marketData['ath']?['usd'] as num?)?.toDouble(),
      athChangePercentage:
          (marketData['ath_change_percentage']?['usd'] as num?)?.toDouble(),
      atl: (marketData['atl']?['usd'] as num?)?.toDouble(),
      atlChangePercentage:
          (marketData['atl_change_percentage']?['usd'] as num?)?.toDouble(),
      categories: categories,
      homepageUrl: homepage.isNotEmpty ? homepage.first : null,
      whitepaperUrl: whitepaper,
      sparkline7d: sparklinePrices,
    );
  }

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
        circulatingSupply,
        totalSupply,
        ath,
        athChangePercentage,
        atl,
        atlChangePercentage,
        categories,
        homepageUrl,
        whitepaperUrl,
        sparkline7d,
      ];
}


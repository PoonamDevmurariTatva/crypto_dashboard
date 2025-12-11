import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../bloc/detail/detail_bloc.dart';
import '../../data/models/viewed_coin_model.dart';
import '../../data/local_storage/local_storage_service.dart';

/// Detail screen showing comprehensive information about a cryptocurrency
class DetailScreen extends StatelessWidget {
  final String coinId;

  const DetailScreen({super.key, required this.coinId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Details'),
        ),
        body: BlocConsumer<DetailBloc, DetailState>(
          listener: (context, state) {
            if (state is DetailLoaded) {
              // Save viewed coin to storage when loaded
              final storageService = LocalStorageService();
              final viewedCoin = ViewedCoinModel(
                id: state.coin.id,
                name: state.coin.name,
                symbol: state.coin.symbol,
                price: state.coin.currentPrice,
                priceChange24h: state.coin.priceChangePercentage24h,
                viewedAt: DateTime.now(),
              );
              storageService.addViewedCoin(viewedCoin);
            }
          },
          builder: (context, state) {
            if (state is DetailLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is DetailError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      'Error: ${state.message}',
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<DetailBloc>().add(DetailLoadCoin(coinId));
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state is DetailLoaded) {
              return _DetailContent(coin: state.coin);
            }

            return const SizedBox.shrink();
          },
        ),
      );

  }
}

class _DetailContent extends StatelessWidget {
  final dynamic coin;

  const _DetailContent({required this.coin});

  @override
  Widget build(BuildContext context) {
    final priceFormatter = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
    final percentageFormatter = NumberFormat.decimalPercentPattern(decimalDigits: 2);
    final volatilityScore = coin.volatilityScore;
    final volatilityColor = _getVolatilityColor(volatilityScore);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final priceChange24h = coin.priceChangePercentage24h ?? 0.0;
    final isPositive = priceChange24h >= 0;
    final positiveColor = const Color(0xFF10B981);
    final negativeColor = const Color(0xFFEF4444);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with image and name
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isDark ? const Color(0xFF374151) : Colors.grey[100],
                  ),
                  child: ClipOval(
                    child: coin.image.isNotEmpty
                        ? Image.network(
                            coin.image,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Icon(
                              Icons.currency_bitcoin,
                              size: 32,
                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                            ),
                          )
                        : Icon(
                            Icons.currency_bitcoin,
                            size: 32,
                            color: isDark ? Colors.grey[400] : Colors.grey[600],
                          ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        coin.name,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : const Color(0xFF1F2937),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        coin.symbol.toUpperCase(),
                        style: TextStyle(
                          fontSize: 16,
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Current Price Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isPositive
                    ? [positiveColor.withOpacity(0.1), positiveColor.withOpacity(0.05)]
                    : [negativeColor.withOpacity(0.1), negativeColor.withOpacity(0.05)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: (isPositive ? positiveColor : negativeColor).withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current Price',
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  priceFormatter.format(coin.currentPrice),
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : const Color(0xFF1F2937),
                  ),
                ),
                if (coin.priceChangePercentage24h != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: (isPositive ? positiveColor : negativeColor).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isPositive ? Icons.trending_up : Icons.trending_down,
                          size: 18,
                          color: isPositive ? positiveColor : negativeColor,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${coin.priceChangePercentage24h!.toStringAsFixed(2)}% (24h)',
                          style: TextStyle(
                            color: isPositive ? positiveColor : negativeColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Volatility Score Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Volatility Score',
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: volatilityColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      volatilityScore.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: volatilityColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  _getVolatilityLabel(volatilityScore),
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Price Metrics Section
          Text(
            'Price Metrics',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : const Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                _MetricRow(
                  label: '24h High',
                  value: coin.high24h != null
                      ? priceFormatter.format(coin.high24h)
                      : 'N/A',
                ),
                _MetricRow(
                  label: '24h Low',
                  value: coin.low24h != null
                      ? priceFormatter.format(coin.low24h)
                      : 'N/A',
                ),
                _MetricRow(
                  label: '7d Change',
                  value: coin.priceChangePercentage7d != null
                      ? percentageFormatter.format(coin.priceChangePercentage7d! / 100)
                      : 'N/A',
                  color: coin.priceChangePercentage7d != null
                      ? (coin.priceChangePercentage7d! >= 0 ? positiveColor : negativeColor)
                      : null,
                ),
                _MetricRow(
                  label: '30d Change',
                  value: coin.priceChangePercentage30d != null
                      ? percentageFormatter.format(coin.priceChangePercentage30d! / 100)
                      : 'N/A',
                  color: coin.priceChangePercentage30d != null
                      ? (coin.priceChangePercentage30d! >= 0 ? positiveColor : negativeColor)
                      : null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Market Data Section
          Text(
            'Market Data',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : const Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                if (coin.marketCap != null)
                  _MetricRow(
                    label: 'Market Cap',
                    value: _formatLargeNumber(coin.marketCap!),
                  ),
                if (coin.marketCapRank != null)
                  _MetricRow(
                    label: 'Market Cap Rank',
                    value: '#${coin.marketCapRank}',
                  ),
                if (coin.totalVolume != null)
                  _MetricRow(
                    label: '24h Volume',
                    value: _formatLargeNumber(coin.totalVolume!),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getVolatilityColor(double score) {
    if (score < 5) return Colors.green;
    if (score < 15) return Colors.orange;
    return Colors.red;
  }

  String _getVolatilityLabel(double score) {
    if (score < 5) return 'Low volatility';
    if (score < 15) return 'Moderate volatility';
    return 'High volatility';
  }

  String _formatLargeNumber(double number) {
    if (number >= 1e12) {
      return '\$${(number / 1e12).toStringAsFixed(2)}T';
    } else if (number >= 1e9) {
      return '\$${(number / 1e9).toStringAsFixed(2)}B';
    } else if (number >= 1e6) {
      return '\$${(number / 1e6).toStringAsFixed(2)}M';
    } else {
      return NumberFormat.currency(symbol: '\$', decimalDigits: 0).format(number);
    }
  }
}

class _MetricRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;

  const _MetricRow({
    required this.label,
    required this.value,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 15,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: color ?? (isDark ? Colors.white : const Color(0xFF1F2937)),
            ),
          ),
        ],
      ),
    );
  }
}


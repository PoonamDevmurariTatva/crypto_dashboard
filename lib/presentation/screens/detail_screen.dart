import 'package:crypto_dashboard/app/app_string.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../bloc/detail/detail_bloc.dart';
import '../../data/models/viewed_coin_model.dart';
import '../../data/local_storage/local_storage_service.dart';
import '../widget/price_chart_widget.dart';

/// Detail screen showing comprehensive information about a cryptocurrency
class DetailScreen extends StatelessWidget {
  final String coinId;

  const DetailScreen({super.key, required this.coinId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: BlocConsumer<DetailBloc, DetailState>(
          listener: (context, state) {
            if (state is DetailLoaded) {
              final storageService = LocalStorageService();
              storageService.addViewedCoin(
                ViewedCoinModel(
                  id: state.coin.id,
                  image: state.coin.image,
                  name: state.coin.name,
                  symbol: state.coin.symbol,
                  price: state.coin.currentPrice,
                  priceChange24h: state.coin.priceChangePercentage24h,
                  viewedAt: DateTime.now(),
                ),
              );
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
                    const Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '${AppString.error}: ${state.message}',
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<DetailBloc>().add(DetailLoadCoin(coinId));
                      },
                      child: const Text(AppString.retry),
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
      ),
    );
  }
}

class _DetailContent extends StatelessWidget {
  final dynamic coin;

  const _DetailContent({required this.coin});

  @override
  Widget build(BuildContext context) {
    final priceFormatter = NumberFormat.currency(
      symbol: '\$',
      decimalDigits: 2,
    );
    final percentageFormatter = NumberFormat.decimalPercentPattern(
      decimalDigits: 2,
    );
    final volatilityScore = coin.volatilityScore;
    final volatilityColor = _getVolatilityColor(volatilityScore);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final priceChange24h = coin.priceChangePercentage24h ?? 0.0;
    final isPositive = priceChange24h >= 0;
    final positiveColor = const Color(0xFF10B981);
    final negativeColor = const Color(0xFFEF4444);
    final hasSparkline = (coin.sparkline7d as List?)?.isNotEmpty == true;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            },
          ),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF7F5AF0), Color(0xFF5A8DEE)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.15),
                          ),
                          child: ClipOval(
                            child: coin.image.isNotEmpty
                                ? Image.network(
                                    coin.image,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => const Icon(
                                      Icons.currency_bitcoin,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(
                                    Icons.currency_bitcoin,
                                    color: Colors.white,
                                  ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              coin.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              coin.symbol.toUpperCase(),
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: const [
                          Text(
                            AppString.usd,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(Icons.keyboard_arrow_down, color: Colors.white),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          priceFormatter.format(coin.currentPrice),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              isPositive
                                  ? Icons.trending_up
                                  : Icons.trending_down,
                              color: isPositive ? positiveColor : negativeColor,
                              size: 18,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${priceChange24h.toStringAsFixed(2)}% (${coin.priceChange24h?.toStringAsFixed(2) ?? '0'})',
                              style: TextStyle(
                                color: isPositive
                                    ? positiveColor
                                    : negativeColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Icon(
                      Icons.star_border,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Time filters
          PriceChartWidget(
            chartValues: [
              coin.priceChangePercentage24h.abs(),
              coin.priceChangePercentage7d.abs(),
              coin.priceChangePercentage14d.abs(),
              coin.priceChangePercentage30d.abs(),
              // coin.priceChangePercentage60d.abs(),
              // coin.priceChangePercentage200d.abs(),
              // coin.priceChangePercentage1y.abs(),
            ],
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
                  AppString.volatilityScore,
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
            AppString.priceMetrics,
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
                      ? percentageFormatter.format(
                          coin.priceChangePercentage7d! / 100,
                        )
                      : 'N/A',
                  color: coin.priceChangePercentage7d != null
                      ? (coin.priceChangePercentage7d! >= 0
                            ? positiveColor
                            : negativeColor)
                      : null,
                ),
                _MetricRow(
                  label: '30d Change',
                  value: coin.priceChangePercentage30d != null
                      ? percentageFormatter.format(
                          coin.priceChangePercentage30d! / 100,
                        )
                      : 'N/A',
                  color: coin.priceChangePercentage30d != null
                      ? (coin.priceChangePercentage30d! >= 0
                            ? positiveColor
                            : negativeColor)
                      : null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Market Data Section
          Text(
            AppString.marketData,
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
                if (coin.ath != null)
                  _MetricRow(
                    label: 'All Time High',
                    value: _formatCurrency(coin.ath!),
                  ),
                if (coin.atl != null)
                  _MetricRow(
                    label: 'All Time Low',
                    value: _formatCurrency(coin.atl!),
                  ),
                if (coin.circulatingSupply != null)
                  _MetricRow(
                    label: 'Circulating Supply',
                    value: _formatLargeNumber(coin.circulatingSupply!),
                  ),
                if (coin.totalSupply != null)
                  _MetricRow(
                    label: 'Max Supply',
                    value: _formatLargeNumber(coin.totalSupply!),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Description
          Text(
            AppString.statistics,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : const Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              _plainDescription(coin.description ?? AppString.noDescription),
              style: TextStyle(
                color: isDark ? Colors.grey[300] : Colors.grey[800],
                height: 1.5,
              ),
              maxLines: 6,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 24),

          // Categories
          if (coin.categories.isNotEmpty) ...[
            Text(
              'Categories',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : const Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: coin.categories
                  .take(12)
                  .map<Widget>(
                    (c) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1F2937) : Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: isDark
                              ? const Color(0xFF374151)
                              : Colors.grey[300]!,
                        ),
                      ),
                      child: Text(
                        c,
                        style: TextStyle(
                          color: isDark
                              ? Colors.grey[200]
                              : const Color(0xFF1F2937),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 24),
          ],

          // Links
          if (coin.homepageUrl != null || coin.whitepaperUrl != null) ...[
            Text(
              AppString.links,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : const Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1F2937) : Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  if (coin.homepageUrl != null)
                    _LinkRow(
                      label: AppString.officialWebsite,
                      url: coin.homepageUrl!,
                    ),
                  if (coin.whitepaperUrl != null)
                    _LinkRow(
                      label: AppString.whitepaper,
                      url: coin.whitepaperUrl!,
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],

          // Buy / Sell buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF22C55E),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    AppString.buy,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF43F5E),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    AppString.sell,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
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
      return NumberFormat.currency(
        symbol: '\$',
        decimalDigits: 0,
      ).format(number);
    }
  }

  String _formatCurrency(double value) {
    return NumberFormat.currency(symbol: '\$').format(value);
  }

  String _plainDescription(String value) {
    final stripped = value.replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), ' ').trim();
    return stripped.isEmpty ? 'No description available.' : stripped;
  }
}

class _MetricRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;

  const _MetricRow({required this.label, required this.value, this.color});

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

class _Pill extends StatelessWidget {
  final String text;
  final bool selected;

  const _Pill({required this.text, this.selected = false});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: selected
            ? const Color(0xFF22C55E).withOpacity(0.15)
            : (isDark ? const Color(0xFF1F2937) : Colors.white),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected
              ? const Color(0xFF22C55E)
              : (isDark ? const Color(0xFF2C3344) : Colors.grey[300]!),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected
              ? const Color(0xFF16A34A)
              : (isDark ? Colors.grey[200] : Colors.grey[700]),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _LinkRow extends StatelessWidget {
  final String label;
  final String url;

  const _LinkRow({required this.label, required this.url});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isDark ? Colors.grey[200] : const Color(0xFF2563EB),
              fontWeight: FontWeight.w600,
            ),
          ),
          const Icon(Icons.open_in_new, size: 18),
        ],
      ),
    );
  }
}

class _Sparkline extends StatelessWidget {
  final List<double> data;
  final bool positive;
  final Color positiveColor;
  final Color negativeColor;
  final bool isDark;

  const _Sparkline({
    required this.data,
    required this.positive,
    required this.positiveColor,
    required this.negativeColor,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F2937) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? const Color(0xFF2C3344) : Colors.grey[200]!,
        ),
      ),
      padding: const EdgeInsets.all(12),
      child: CustomPaint(
        painter: _SparklinePainter(
          data: data,
          lineColor: positive ? positiveColor : negativeColor,
          fillColor: (positive ? positiveColor : negativeColor).withOpacity(
            0.15,
          ),
          axisColor: isDark ? const Color(0xFF374151) : Colors.grey[300]!,
        ),
        child: Container(),
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  final List<double> data;
  final Color lineColor;
  final Color fillColor;
  final Color axisColor;

  _SparklinePainter({
    required this.data,
    required this.lineColor,
    required this.fillColor,
    required this.axisColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;
    final minY = data.reduce((a, b) => a < b ? a : b);
    final maxY = data.reduce((a, b) => a > b ? a : b);
    final range = (maxY - minY).abs() < 1e-6 ? 1 : (maxY - minY);

    final path = Path();
    final stepX = size.width / (data.length - 1);
    for (int i = 0; i < data.length; i++) {
      final x = stepX * i;
      final normY = (data[i] - minY) / range;
      final y = size.height - (normY * size.height);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    // Fill
    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    final fillPaint = Paint()
      ..color = fillColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(fillPath, fillPaint);

    // Line
    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, linePaint);

    // Baseline
    final baselinePaint = Paint()
      ..color = axisColor
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    final midY = size.height;
    canvas.drawLine(Offset(0, midY), Offset(size.width, midY), baselinePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

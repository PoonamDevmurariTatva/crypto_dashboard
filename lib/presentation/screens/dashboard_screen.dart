import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../data/local_storage/local_storage_service.dart';
import '../../data/models/viewed_coin_model.dart';
import '../bloc/dashboard/dashboard_bloc.dart';

/// Dashboard screen displaying list of cryptocurrencies with search and pagination
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _WalletHeader extends StatelessWidget {
  final bool isDark;

  const _WalletHeader({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF1D8DF7),
            Color(0xFF1A6FE8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.25),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                'My Wallet',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const SizedBox(height: 12),

                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: const [
                    Text(
                      'USD',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          Align(alignment: Alignment.center,
            child: Text(
              '\$8,540.00',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 28,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _WalletAction(
                label: 'Transfer',
                icon: Icons.sync_alt,
                isDark: isDark,
              ),
              _WalletAction(
                label: 'Deposit',
                icon: Icons.account_balance_wallet_outlined,
                isDark: isDark,
              ),
              _WalletAction(
                label: 'Swap',
                icon: Icons.swap_horiz,
                isDark: isDark,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WalletAction extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isDark;

  const _WalletAction({
    required this.label,
    required this.icon,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentlyViewedSection extends StatelessWidget {
  final bool isDark;
  final List<ViewedCoinModel> items;

  const _RecentlyViewedSection({
    required this.isDark,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recently Viewed',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Text(
              'No items yet',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                  ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Recently Viewed',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final coin = items[index];
              return Container(
                width: 180,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1F2937) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? const Color(0xFF374151) : Colors.grey[200]!,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(isDark ? 0.1 : 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 14,
                          backgroundColor:
                              isDark ? const Color(0xFF374151) : Colors.grey[100],
                          child: Text(
                            coin.symbol.toUpperCase().substring(0, 1),
                            style: TextStyle(
                              color: isDark ? Colors.white : const Color(0xFF1F2937),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            coin.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: isDark ? Colors.white : const Color(0xFF1F2937),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          (coin.priceChange24h ?? 0) >= 0
                              ? '+${(coin.priceChange24h ?? 0).toStringAsFixed(2)}'
                              : (coin.priceChange24h ?? 0).toStringAsFixed(2),
                          style: TextStyle(
                            color: (coin.priceChange24h ?? 0) >= 0
                                ? const Color(0xFF10B981)
                                : const Color(0xFFEF4444),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          coin.price.toStringAsFixed(2),
                          style: TextStyle(
                            color: isDark ? Colors.grey[300] : Colors.grey[800],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _DashboardScreenState extends State<DashboardScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final LocalStorageService _storageService = LocalStorageService();
  List<ViewedCoinModel> _recentlyViewed = [];

  @override
  void initState() {
    super.initState();
    // Markets are loaded when BLoC is created in router
    _scrollController.addListener(_onScroll);
    _initStorageAndLoad();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.9) {
      context.read<DashboardBloc>().add(const DashboardLoadMore());
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadRecentlyViewed() {
    final items = _storageService.getLastViewedCoins(5);
    setState(() {
      _recentlyViewed = items;
    });
  }

  Future<void> _initStorageAndLoad() async {
    await _storageService.init();
    if (!mounted) return;
    _loadRecentlyViewed();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Crypto Dashboard'),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF374151) : const Color(0xFF6366F1).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.summarize),
              onPressed: () {
                context.push('/summary');
              },
              tooltip: 'View Summary',
              color: isDark ? Colors.white : const Color(0xFF6366F1),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween, // spread evenly
          children: [
            Image.asset('assets/images/user_pic.png',
              width: 50,     // fixed width — adjust as needed
              height: 50,    // fixed height
              fit: BoxFit.cover,
            ),

            Row(
              children: [
                Image.asset('assets/images/search.png',
                  width: 50,     // fixed width — adjust as needed
                  height: 50,    // fixed height
                  fit: BoxFit.cover,
                ),

                Image.asset('assets/images/notification.png',
                  width: 50,     // fixed width — adjust as needed
                  height: 50,    // fixed height
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ],),
        ),
        _WalletHeader(isDark: isDark),
          const SizedBox(height: 16),
          _RecentlyViewedSection(
            isDark: isDark,
            items: _recentlyViewed,
          ),
          const SizedBox(height: 8),
          Align(alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20),
              child: Text(
                'Trending',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

              // Header section
          // Column(
          //   crossAxisAlignment: CrossAxisAlignment.start,
          //   children: [
          //     ),
          //     ),
          //     const SizedBox(height: 16),
          //     // Search bar
          //     // TextField(
          //     //   controller: _searchController,
          //     //   decoration: InputDecoration(
          //     //     hintText: 'Search cryptocurrencies...',
              //     prefixIcon: Icon(
              //       Icons.search,
              //       color: isDark ? Colors.grey[400] : Colors.grey[600],
              //     ),
              //     suffixIcon: _searchController.text.isNotEmpty
              //     ? IconButton(
              //         icon: Icon(
              //           Icons.clear,
              //           color: isDark ? Colors.grey[400] : Colors.grey[600],
              //         ),
              //         onPressed: () {
              //           _searchController.clear();
              //           context
              //               .read<DashboardBloc>()
              //               .add(const DashboardSearch(''));
              //         },
              //       )
              //     : null,
              //   ),
              //   onChanged: (value) {
              //     setState(() {}); // Rebuild to show/hide clear button
              //     context.read<DashboardBloc>().add(DashboardSearch(value));
              //   },
              // ),
          //  ],
         // ),
          // List
          Expanded(
            child: BlocBuilder<DashboardBloc, DashboardState>(
              builder: (context, state) {
                if (state is DashboardLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is DashboardError) {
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
                            context
                                .read<DashboardBloc>()
                                .add(const DashboardLoadMarkets());
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                if (state is DashboardLoaded) {
                  if (state.coins.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.search_off, size: 64),
                          const SizedBox(height: 16),
                          Text(
                            'No coins found',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      context.read<DashboardBloc>().add(const DashboardRefresh());
                      await Future.delayed(const Duration(milliseconds: 500));
                    },
                    child: ListView.builder(
                      controller: _scrollController,
                      itemCount: state.coins.length + (state.hasMore ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == state.coins.length) {
                          return const Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }

                        final coin = state.coins[index];
                        return _CoinListItem(
                          coin: coin,
                          onViewed: _loadRecentlyViewed,
                        );
                      },
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Individual coin list item widget (optimized for performance)
class _CoinListItem extends StatelessWidget {
  final dynamic coin;
  final VoidCallback onViewed;

  const _CoinListItem({required this.coin, required this.onViewed});

  @override
  Widget build(BuildContext context) {
    final priceChange = coin.priceChangePercentage24h ?? 0.0;
    final isPositive = priceChange >= 0;
    final priceFormatter = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final positiveColor = const Color(0xFF10B981); // Green
    final negativeColor = const Color(0xFFEF4444); // Red

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () async {
            await context.push('/detail/${coin.id}');
            onViewed();
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark ? const Color(0xFF374151) : Colors.grey[200]!,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                // Coin image
                Container(
                  width: 48,
                  height: 48,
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
                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                            ),
                          )
                        : Icon(
                            Icons.currency_bitcoin,
                            color: isDark ? Colors.grey[400] : Colors.grey[600],
                          ),
                  ),
                ),
                const SizedBox(width: 16),
                // Coin info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        coin.name,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: isDark ? Colors.white : const Color(0xFF1F2937),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        coin.symbol.toUpperCase(),
                        style: TextStyle(
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                // Price info
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      priceFormatter.format(coin.currentPrice),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isDark ? Colors.white : const Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: (isPositive ? positiveColor : negativeColor).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isPositive ? Icons.trending_up : Icons.trending_down,
                            size: 14,
                            color: isPositive ? positiveColor : negativeColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${priceChange.toStringAsFixed(2)}%',
                            style: TextStyle(
                              color: isPositive ? positiveColor : negativeColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


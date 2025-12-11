import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/crypto_market_model.dart';
import '../../../data/repository/crypto_repository.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

/// BLoC for managing dashboard state (market list, pagination, search)
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final CryptoRepository _repository;
  int _currentPage = 1;
  final int _perPage = 50;
  List<CryptoMarketModel> _allCoins = [];
  String _searchQuery = '';

  DashboardBloc({CryptoRepository? repository})
      : _repository = repository ?? CryptoRepository(),
        super(DashboardInitial()) {
    on<DashboardLoadMarkets>(_onLoadMarkets);
    on<DashboardLoadMore>(_onLoadMore);
    on<DashboardRefresh>(_onRefresh);
    on<DashboardSearch>(_onSearch);
  }

  Future<void> _onLoadMarkets(
    DashboardLoadMarkets event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardLoading());
    try {
      _currentPage = 1;
      final coins = await _repository.getMarkets(page: _currentPage, perPage: _perPage);
      _allCoins = coins;
      emit(DashboardLoaded(
        coins: _filterCoins(_allCoins),
        hasMore: coins.length == _perPage,
      ));
    } catch (e) {
      emit(DashboardError(message: e.toString()));
    }
  }

  Future<void> _onLoadMore(
    DashboardLoadMore event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is DashboardLoaded) {
      final currentState = state as DashboardLoaded;
      if (!currentState.hasMore || currentState.isLoadingMore) {
        return;
      }

      emit(currentState.copyWith(isLoadingMore: true));

      try {
        _currentPage++;
        final coins = await _repository.getMarkets(page: _currentPage, perPage: _perPage);
        _allCoins.addAll(coins);
        emit(DashboardLoaded(
          coins: _filterCoins(_allCoins),
          hasMore: coins.length == _perPage,
          isLoadingMore: false,
        ));
      } catch (e) {
        emit(DashboardError(message: e.toString()));
      }
    }
  }

  Future<void> _onRefresh(
    DashboardRefresh event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is DashboardLoaded) {
      emit((state as DashboardLoaded).copyWith(isRefreshing: true));
    }

    try {
      _currentPage = 1;
      final coins = await _repository.getMarkets(page: _currentPage, perPage: _perPage);
      _allCoins = coins;
      emit(DashboardLoaded(
        coins: _filterCoins(_allCoins),
        hasMore: coins.length == _perPage,
        isRefreshing: false,
      ));
    } catch (e) {
      emit(DashboardError(message: e.toString()));
    }
  }

  void _onSearch(
    DashboardSearch event,
    Emitter<DashboardState> emit,
  ) {
    _searchQuery = event.query.toLowerCase();
    if (state is DashboardLoaded) {
      emit((state as DashboardLoaded).copyWith(
        coins: _filterCoins(_allCoins),
      ));
    }
  }

  List<CryptoMarketModel> _filterCoins(List<CryptoMarketModel> coins) {
    if (_searchQuery.isEmpty) {
      return coins;
    }
    return coins.where((coin) {
      return coin.name.toLowerCase().contains(_searchQuery) ||
          coin.symbol.toLowerCase().contains(_searchQuery);
    }).toList();
  }
}


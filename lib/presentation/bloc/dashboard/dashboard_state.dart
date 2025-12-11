part of 'dashboard_bloc.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final List<CryptoMarketModel> coins;
  final bool hasMore;
  final bool isLoadingMore;
  final bool isRefreshing;

  const DashboardLoaded({
    required this.coins,
    this.hasMore = false,
    this.isLoadingMore = false,
    this.isRefreshing = false,
  });

  DashboardLoaded copyWith({
    List<CryptoMarketModel>? coins,
    bool? hasMore,
    bool? isLoadingMore,
    bool? isRefreshing,
  }) {
    return DashboardLoaded(
      coins: coins ?? this.coins,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }

  @override
  List<Object?> get props => [coins, hasMore, isLoadingMore, isRefreshing];
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError({required this.message});

  @override
  List<Object?> get props => [message];
}


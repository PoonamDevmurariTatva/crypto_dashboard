part of 'dashboard_bloc.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

class DashboardLoadMarkets extends DashboardEvent {
  const DashboardLoadMarkets();
}

class DashboardLoadMore extends DashboardEvent {
  const DashboardLoadMore();
}

class DashboardRefresh extends DashboardEvent {
  const DashboardRefresh();
}

class DashboardSearch extends DashboardEvent {
  final String query;

  const DashboardSearch(this.query);

  @override
  List<Object?> get props => [query];
}


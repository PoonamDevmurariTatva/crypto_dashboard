import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../data/repository/crypto_repository.dart';
import '../presentation/bloc/dashboard/dashboard_bloc.dart';
import '../presentation/bloc/detail/detail_bloc.dart';
import '../presentation/bloc/summary/summary_bloc.dart';
import '../presentation/screens/dashboard_screen.dart';
import '../presentation/screens/detail_screen.dart';
import '../presentation/screens/summary_screen.dart';

/// Application routing configuration
class AppRouter {
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => BlocProvider(
          create: (context) => DashboardBloc(
            repository: CryptoRepository(),
          )..add(const DashboardLoadMarkets()),
          child: const DashboardScreen(),
        ),
      ),
      GoRoute(
        path: '/detail/:coinId',
        builder: (context, state) {
          final coinId = state.pathParameters['coinId']!;
          return BlocProvider(
            create: (context) => DetailBloc(
              repository: CryptoRepository(),
            )..add(DetailLoadCoin(coinId)),
            child: DetailScreen(coinId: coinId),
          );
        },
      ),
      GoRoute(
        path: '/summary',
        builder: (context, state) => BlocProvider(
          create: (context) => SummaryBloc()..add(const SummaryLoad()),
          child: const SummaryScreen(),
        ),
      ),
    ],
  );
}


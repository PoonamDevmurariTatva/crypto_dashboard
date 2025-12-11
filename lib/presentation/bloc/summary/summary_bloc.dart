import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/viewed_coin_model.dart';
import '../../../data/local_storage/local_storage_service.dart';

part 'summary_event.dart';
part 'summary_state.dart';

/// BLoC for managing summary screen state
class SummaryBloc extends Bloc<SummaryEvent, SummaryState> {
  final LocalStorageService _storageService;

  SummaryBloc({LocalStorageService? storageService})
      : _storageService = storageService ?? LocalStorageService(),
        super(SummaryInitial()) {
    on<SummaryLoad>(_onLoad);
    on<SummaryClear>(_onClear);
  }

  Future<void> _onLoad(
    SummaryLoad event,
    Emitter<SummaryState> emit,
  ) async {
    emit(SummaryLoading());
    try {
      final viewedCoins = _storageService.getLastViewedCoins(3);
      
      if (viewedCoins.isEmpty) {
        emit(SummaryEmpty());
        return;
      }

      // Calculate average price
      final avgPrice = viewedCoins
          .map((c) => c.price)
          .reduce((a, b) => a + b) /
          viewedCoins.length;

      // Find best and worst performers
      ViewedCoinModel? bestPerformer;
      ViewedCoinModel? worstPerformer;
      double? bestChange;
      double? worstChange;

      for (final coin in viewedCoins) {
        final change = coin.priceChange24h ?? 0.0;
        if (bestChange == null || change > bestChange) {
          bestChange = change;
          bestPerformer = coin;
        }
        if (worstChange == null || change < worstChange) {
          worstChange = change;
          worstPerformer = coin;
        }
      }

      emit(SummaryLoaded(
        viewedCoins: viewedCoins,
        averagePrice: avgPrice,
        bestPerformer: bestPerformer,
        worstPerformer: worstPerformer,
      ));
    } catch (e) {
      emit(SummaryError(message: e.toString()));
    }
  }

  Future<void> _onClear(
    SummaryClear event,
    Emitter<SummaryState> emit,
  ) async {
    try {
      await _storageService.clearViewedCoins();
      emit(SummaryEmpty());
    } catch (e) {
      emit(SummaryError(message: e.toString()));
    }
  }
}


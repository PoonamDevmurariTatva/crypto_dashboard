import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/crypto_detail_model.dart';
import '../../../data/repository/crypto_repository.dart';

part 'detail_event.dart';
part 'detail_state.dart';

/// BLoC for managing coin detail screen state
class DetailBloc extends Bloc<DetailEvent, DetailState> {
  final CryptoRepository _repository;

  DetailBloc({CryptoRepository? repository})
      : _repository = repository ?? CryptoRepository(),
        super(DetailInitial()) {
    on<DetailLoadCoin>(_onLoadCoin);
  }

  Future<void> _onLoadCoin(
    DetailLoadCoin event,
    Emitter<DetailState> emit,
  ) async {
    emit(DetailLoading());
    try {
      final coin = await _repository.getCoinDetail(event.coinId);
      emit(DetailLoaded(coin: coin));
    } catch (e) {
      emit(DetailError(message: e.toString()));
    }
  }
}


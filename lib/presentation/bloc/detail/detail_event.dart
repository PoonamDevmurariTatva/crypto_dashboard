part of 'detail_bloc.dart';

abstract class DetailEvent extends Equatable {
  const DetailEvent();

  @override
  List<Object?> get props => [];
}

class DetailLoadCoin extends DetailEvent {
  final String coinId;

  const DetailLoadCoin(this.coinId);

  @override
  List<Object?> get props => [coinId];
}


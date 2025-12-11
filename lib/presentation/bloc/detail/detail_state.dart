part of 'detail_bloc.dart';

abstract class DetailState extends Equatable {
  const DetailState();

  @override
  List<Object?> get props => [];
}

class DetailInitial extends DetailState {}

class DetailLoading extends DetailState {}

class DetailLoaded extends DetailState {
  final CryptoDetailModel coin;

  const DetailLoaded({required this.coin});

  @override
  List<Object?> get props => [coin];
}

class DetailError extends DetailState {
  final String message;

  const DetailError({required this.message});

  @override
  List<Object?> get props => [message];
}


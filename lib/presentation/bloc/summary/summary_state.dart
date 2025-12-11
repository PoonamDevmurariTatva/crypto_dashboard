part of 'summary_bloc.dart';

abstract class SummaryState extends Equatable {
  const SummaryState();

  @override
  List<Object?> get props => [];
}

class SummaryInitial extends SummaryState {}

class SummaryLoading extends SummaryState {}

class SummaryLoaded extends SummaryState {
  final List<ViewedCoinModel> viewedCoins;
  final double averagePrice;
  final ViewedCoinModel? bestPerformer;
  final ViewedCoinModel? worstPerformer;

  const SummaryLoaded({
    required this.viewedCoins,
    required this.averagePrice,
    this.bestPerformer,
    this.worstPerformer,
  });

  @override
  List<Object?> get props => [
        viewedCoins,
        averagePrice,
        bestPerformer,
        worstPerformer,
      ];
}

class SummaryEmpty extends SummaryState {}

class SummaryError extends SummaryState {
  final String message;

  const SummaryError({required this.message});

  @override
  List<Object?> get props => [message];
}


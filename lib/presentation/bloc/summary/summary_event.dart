part of 'summary_bloc.dart';

abstract class SummaryEvent extends Equatable {
  const SummaryEvent();

  @override
  List<Object?> get props => [];
}

class SummaryLoad extends SummaryEvent {
  const SummaryLoad();
}

class SummaryClear extends SummaryEvent {
  const SummaryClear();
}


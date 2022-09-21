part of 'timeline_creator_bloc.dart';

abstract class TimelineCreatorState extends Equatable {
  const TimelineCreatorState();

  @override
  List<Object?> get props => [];
}

class TimelineCreatorInitial extends TimelineCreatorState {}

class TimelineCreatorLoading extends TimelineCreatorState {}

class TimelineCreatorSuccess extends TimelineCreatorState {}

class TimelineCreatorFailure extends TimelineCreatorState {
  final String error;

  const TimelineCreatorFailure({required this.error});

  @override
  List<Object?> get props => [error];

  @override
  String toString() {
    return 'TimelineCreator Failure: $error';
  }
}

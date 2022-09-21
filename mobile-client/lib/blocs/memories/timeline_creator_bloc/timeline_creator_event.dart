part of 'timeline_creator_bloc.dart';

abstract class TimelineCreatorEvent extends Equatable {
  const TimelineCreatorEvent();
}

class TimelineCreatorSubmitButtonPressed extends TimelineCreatorEvent {
  final TimelineModel model;

  const TimelineCreatorSubmitButtonPressed(this.model);

  @override
  List<Object?> get props => [model];

  @override
  String toString() {
    return 'SubmitButtonPressed {model: $model}';
  }
}

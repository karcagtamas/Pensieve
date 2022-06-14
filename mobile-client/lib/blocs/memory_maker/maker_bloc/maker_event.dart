part of 'maker_bloc.dart';

abstract class MakerEvent extends Equatable {
  const MakerEvent();
}

class MakerSaveButtonPressed extends MakerEvent {
  final MemoryModel model;

  const MakerSaveButtonPressed(this.model);

  @override
  List<Object?> get props => [model];

  @override
  String toString() {
    return 'SaveButtonPressed {model: $model}';
  }
}

class MakerReseted extends MakerEvent {
  @override
  List<Object?> get props => [];
}

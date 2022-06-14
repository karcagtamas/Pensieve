part of 'memory_maker_bloc.dart';

abstract class MemoryMakerEvent extends Equatable {
  const MemoryMakerEvent();
}

class MemoryMakerSaveButtonPressed extends MemoryMakerEvent {
  final MemoryModel model;

  const MemoryMakerSaveButtonPressed(this.model);

  @override
  List<Object?> get props => [model];

  @override
  String toString() {
    return 'SaveButtonPressed {model: $model}';
  }
}

class MemoryMakerReseted extends MemoryMakerEvent {
  @override
  List<Object?> get props => [];
}

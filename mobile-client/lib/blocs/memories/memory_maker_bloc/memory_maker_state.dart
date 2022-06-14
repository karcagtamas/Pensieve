part of 'memory_maker_bloc.dart';

abstract class MemoryMakerState extends Equatable {
  const MemoryMakerState();

  @override
  List<Object?> get props => [];
}

class MemoryMakerInitial extends MemoryMakerState {}

class MemoryMakerLoading extends MemoryMakerState {}

class MemoryMakerSuccess extends MemoryMakerState {}

class MemoryMakerFailure extends MemoryMakerState {
  final String error;

  const MemoryMakerFailure({required this.error});

  @override
  List<Object?> get props => [error];

  @override
  String toString() {
    return 'Maker Failure: $error';
  }
}

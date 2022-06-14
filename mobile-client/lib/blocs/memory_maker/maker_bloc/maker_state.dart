part of 'maker_bloc.dart';

abstract class MakerState extends Equatable {
  const MakerState();

  @override
  List<Object?> get props => [];
}

class MakerInitial extends MakerState {}

class MakerLoading extends MakerState {}

class MakerSuccess extends MakerState {}

class MakerFailure extends MakerState {
  final String error;

  const MakerFailure({required this.error});

  @override
  List<Object?> get props => [error];

  @override
  String toString() {
    return 'Maker Failure: $error';
  }
}

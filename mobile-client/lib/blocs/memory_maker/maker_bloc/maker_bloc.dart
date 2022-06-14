import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pensieve/models/memory_maker/memory.model.dart';
import 'package:pensieve/repositories/memory_maker/memory_repository.dart';

part 'maker_event.dart';
part 'maker_state.dart';

class MakerBloc extends Bloc<MakerEvent, MakerState> {
  final MemoryRepository memoryRepository;

  MakerBloc({required this.memoryRepository}) : super(MakerInitial()) {
    on<MakerSaveButtonPressed>((event, emit) async {
      emit(MakerLoading());

      try {
        await memoryRepository.createMemory(event.model);

        emit(MakerSuccess());
      } catch (error) {
        emit(MakerFailure(error: error.toString()));
      }
    });

    on<MakerReseted>((event, emit) => emit(MakerInitial()));
  }
}

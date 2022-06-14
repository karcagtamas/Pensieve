import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pensieve/models/memory_maker/memory.model.dart';
import 'package:pensieve/repositories/memory_maker/memory_repository.dart';

part 'memory_maker_event.dart';
part 'memory_maker_state.dart';

class MemoryMakerBloc extends Bloc<MemoryMakerEvent, MemoryMakerState> {
  final MemoryRepository memoryRepository;

  MemoryMakerBloc({required this.memoryRepository})
      : super(MemoryMakerInitial()) {
    on<MemoryMakerSaveButtonPressed>((event, emit) async {
      emit(MemoryMakerLoading());

      try {
        await memoryRepository.createMemory(event.model);

        emit(MemoryMakerSuccess());
      } catch (error) {
        emit(MemoryMakerFailure(error: error.toString()));
      }
    });

    on<MemoryMakerReseted>((event, emit) => emit(MemoryMakerInitial()));
  }
}

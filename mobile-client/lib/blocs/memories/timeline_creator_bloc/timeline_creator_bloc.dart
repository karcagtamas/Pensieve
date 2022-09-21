import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pensieve/models/memory_maker/timeline.model.dart';
import 'package:pensieve/repositories/memories/timeline_repository.dart';

part 'timeline_creator_event.dart';
part 'timeline_creator_state.dart';

class TimelineCreatorBloc
    extends Bloc<TimelineCreatorEvent, TimelineCreatorState> {
  final TimelineRepository timelineRepository;

  TimelineCreatorBloc({required this.timelineRepository})
      : super(TimelineCreatorInitial()) {
    on<TimelineCreatorSubmitButtonPressed>((event, emit) async {
      emit(TimelineCreatorLoading());

      try {
        await timelineRepository.create(event.model);

        emit(TimelineCreatorSuccess());
      } catch (error) {
        emit(TimelineCreatorFailure(error: error.toString()));
      }
    });
  }
}

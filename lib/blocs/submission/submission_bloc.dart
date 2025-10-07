import 'package:bloc/bloc.dart';
import 'package:laboratorium/models/submission_model.dart';
import 'package:laboratorium/services/submission_service.dart';

part 'submission_event.dart';
part 'submission_state.dart';

class SubmissionBloc extends Bloc<SubmissionEvent, SubmissionState> {
  final SubmissionService service;

  SubmissionBloc(this.service) : super(SubmissionInitial()) {
    on<FetchSubmissions>((event, emit) async {
      emit(SubmissionLoading());
      try {
        final submissions = await service.fetchSubmissions();
        emit(SubmissionLoaded(submissions));
      } catch (e) {
        emit(SubmissionError(e.toString()));
      }
    });
  }
}

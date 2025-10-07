import 'package:bloc/bloc.dart';
import 'package:laboratorium/models/parameter_model.dart';
import 'package:laboratorium/services/parameter_service.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

part 'parameter_event.dart';
part 'parameter_state.dart';

class ParameterBloc extends Bloc<ParameterEvent, ParameterState> {
  final ParameterService parameterService;

  ParameterBloc(this.parameterService) : super(ParameterInitial()) {
    on<FetchParameter>((event, emit) async {
      emit(ParameterLoading());
      try {
        final parameter = await parameterService.fetchParameter();
        emit(ParameterLoaded(parameter));
      } catch (e) {
        emit(ParameterError(e.toString()));
      }
    });
  }
}

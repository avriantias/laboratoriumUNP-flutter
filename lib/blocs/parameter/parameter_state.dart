part of 'parameter_bloc.dart';

@immutable
sealed class ParameterState {}

class ParameterInitial extends ParameterState {}

class ParameterLoading extends ParameterState {}

class ParameterLoaded extends ParameterState {
  final List<Parameter> parameter;
  ParameterLoaded(this.parameter);
}

class ParameterError extends ParameterState {
  final String message;
  ParameterError(this.message);
}

part of 'submission_bloc.dart';

abstract class SubmissionState {}

class SubmissionInitial extends SubmissionState {}

class SubmissionLoading extends SubmissionState {}

class SubmissionLoaded extends SubmissionState {
  final List<SubmissionModel> submissions;
  SubmissionLoaded(this.submissions);
}

class SubmissionError extends SubmissionState {
  final String message;
  SubmissionError(this.message);
}

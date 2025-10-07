part of 'pengajuan_bloc.dart';

abstract class PengajuanState extends Equatable {
  @override
  List<Object> get props => [];
}

class PengajuanInitial extends PengajuanState {}

class PengajuanLoading extends PengajuanState {}

class PengajuanSuccess extends PengajuanState {
  final String message;

  PengajuanSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class PengajuanFailure extends PengajuanState {
  final String error;

  PengajuanFailure(this.error);

  @override
  List<Object> get props => [error];
}

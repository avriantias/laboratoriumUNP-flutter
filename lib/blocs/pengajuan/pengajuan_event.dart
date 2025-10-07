part of 'pengajuan_bloc.dart';

abstract class PengajuanEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class SubmitPengajuan extends PengajuanEvent {
  final Map<String, dynamic> data;
  final File? fileSurat;

  SubmitPengajuan(this.data, this.fileSurat);

  @override
  List<Object> get props => [data, fileSurat ?? ""];
}

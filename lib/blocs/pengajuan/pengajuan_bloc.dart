import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:laboratorium/services/pengajuan_service.dart';

part 'pengajuan_event.dart';
part 'pengajuan_state.dart';

class PengajuanBloc extends Bloc<PengajuanEvent, PengajuanState> {
  final PengajuanService pengajuanService;

  PengajuanBloc(this.pengajuanService) : super(PengajuanInitial()) {
    on<SubmitPengajuan>((event, emit) async {
      emit(PengajuanLoading());

      try {
        final response =
            await pengajuanService.submitPengajuan(event.data, event.fileSurat);

        if (response.statusCode == 201) {
          emit(PengajuanSuccess("Pengajuan berhasil dikirim"));
        } else {
          emit(PengajuanFailure(
              "Gagal mengirim pengajuan: ${response.body}")); // ✅ Perbaikan di sini
        }
      } catch (e) {
        emit(PengajuanFailure("Terjadi kesalahan: $e"));
      }
    });
  }
}

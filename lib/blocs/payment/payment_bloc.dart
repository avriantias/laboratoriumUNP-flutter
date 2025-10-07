import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:laboratorium/models/payment_model.dart';
import 'package:laboratorium/services/payment_service.dart';

part 'payment_event.dart';
part 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentService paymentService;

  PaymentBloc(this.paymentService) : super(PaymentInitial()) {
    on<FetchPayments>((event, emit) async {
      emit(PaymentLoading());
      try {
        final payments = await paymentService.fetchPayments();
        emit(PaymentLoaded(payments));
      } catch (e) {
        emit(PaymentError(e.toString()));
      }
    });

    on<UpdatePayment>((event, emit) async {
      emit(PaymentUpdating());
      try {
        bool success = await paymentService.updatePayment(
          paymentId: event.paymentId,
          paymentMethod: event.paymentMethod,
          paymentProof: event.paymentProof,
        );

        if (success) {
          emit(PaymentUpdated());
          add(FetchPayments()); // Reload data pembayaran setelah update
        } else {
          emit(PaymentUpdateError("Gagal memperbarui pembayaran"));
        }
      } catch (e) {
        emit(PaymentUpdateError("Terjadi kesalahan saat update pembayaran"));
      }
    });
  }
}

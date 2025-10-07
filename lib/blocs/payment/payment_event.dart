part of 'payment_bloc.dart';

abstract class PaymentEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchPayments extends PaymentEvent {}

// ✅ Event untuk Update Pembayaran
class UpdatePayment extends PaymentEvent {
  final int paymentId;
  final String paymentMethod;
  final File? paymentProof; // Bisa null

  UpdatePayment({
    required this.paymentId,
    required this.paymentMethod,
    this.paymentProof,
  });

  @override
  List<Object?> get props => [paymentId, paymentMethod, paymentProof];
}

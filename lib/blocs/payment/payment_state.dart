part of 'payment_bloc.dart';

abstract class PaymentState extends Equatable {
  @override
  List<Object> get props => [];
}

class PaymentInitial extends PaymentState {}

class PaymentLoading extends PaymentState {}

class PaymentLoaded extends PaymentState {
  final List<PaymentModel> payments;

  PaymentLoaded(this.payments);

  @override
  List<Object> get props => [payments];
}

class PaymentError extends PaymentState {
  final String message;

  PaymentError(this.message);

  @override
  List<Object> get props => [message];
}

class PaymentUpdating extends PaymentState {}

class PaymentUpdated extends PaymentState {}

class PaymentUpdateError extends PaymentState {
  final String message;

  PaymentUpdateError(this.message);

  @override
  List<Object> get props => [message];
}

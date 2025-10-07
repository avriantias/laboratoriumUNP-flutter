class PaymentModel {
  final int id;
  final int transactionDetailId;
  final int userId;
  final String? paymentMethod;
  final int paymentAmount;
  final String paymentStatus;
  final String? paymentProof;
  final String paymentCode;
  final DateTime createdAt;
  final DateTime updatedAt;

  PaymentModel({
    required this.id,
    required this.transactionDetailId,
    required this.userId,
    this.paymentMethod,
    required this.paymentAmount,
    required this.paymentStatus,
    this.paymentProof,
    required this.paymentCode,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'],
      transactionDetailId: json['transaction_detail_id'],
      userId: json['user_id'],
      paymentMethod: json['payment_method'],
      paymentAmount: json['payment_amount'],
      paymentStatus: json['payment_status'],
      paymentProof: json['payment_proof'],
      paymentCode: json['payment_code'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}

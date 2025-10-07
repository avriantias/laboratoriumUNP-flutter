import 'dart:convert';

class AuthResponse {
  final String token;
  final User user;

  AuthResponse({required this.token, required this.user});

  factory AuthResponse.fromJson(Map<String, dynamic> json) => AuthResponse(
        token: json['data']['token'],
        user: User.fromJson(json['data']['user']),
      );
}

User userFromJson(String str) => User.fromJson(json.decode(str));
String userToJson(User data) => json.encode(data.toJson());

class User {
  final int id;
  final String name;
  final int roleId;
  final String email;
  final String? emailVerifiedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Role role;
  final List<Transaction> transactions;
  final List<Payment> payments;

  User({
    required this.id,
    required this.name,
    required this.roleId,
    required this.email,
    this.emailVerifiedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.role,
    required this.transactions,
    required this.payments,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"] ?? 0,
        name: json["name"] ?? "",
        roleId: json["role_id"] ?? 0,
        email: json["email"] ?? "",
        emailVerifiedAt: json["email_verified_at"], // Bisa tetap null
        createdAt:
            DateTime.tryParse(json["created_at"] ?? "") ?? DateTime.now(),
        updatedAt:
            DateTime.tryParse(json["updated_at"] ?? "") ?? DateTime.now(),

        role: json["role"] != null
            ? Role.fromJson(json["role"])
            : Role.defaultRole(),

        transactions: (json["transactions"] as List?)
                ?.map((x) => Transaction.fromJson(x))
                .toList() ??
            [],

        payments: (json["payments"] as List?)
                ?.map((x) => Payment.fromJson(x))
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "role_id": roleId,
        "email": email,
        "email_verified_at": emailVerifiedAt ?? '',
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "role": role.toJson(),
        "transactions": transactions.map((x) => x.toJson()).toList(),
        "payment": payments.map((x) => x.toJson()).toList(),
      };
}

class Role {
  final int id;
  final String name;
  final DateTime createdAt;
  final DateTime updatedAt;

  Role({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Role.fromJson(Map<String, dynamic> json) => Role(
        id: json["id"] ?? 0,
        name: json["name"] ?? "Unknown",
        createdAt:
            DateTime.tryParse(json["created_at"] ?? "") ?? DateTime.now(),
        updatedAt:
            DateTime.tryParse(json["updated_at"] ?? "") ?? DateTime.now(),
      );

  factory Role.defaultRole() => Role(
        id: 0,
        name: "Unknown",
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

class Transaction {
  final int id;
  final int userId;
  final String category;
  final String phone;
  final String? instansi;
  final String? noSurat;
  final String? fileSurat;
  final int provinceId;
  final int cityId;
  final int districtId;
  final String address;
  final int statusPengembalianSisa;
  final int statusPengembalianHasil;
  final DateTime createdAt;
  final DateTime updatedAt;

  Transaction({
    required this.id,
    required this.userId,
    required this.category,
    required this.phone,
    this.instansi,
    this.noSurat,
    this.fileSurat,
    required this.provinceId,
    required this.cityId,
    required this.districtId,
    required this.address,
    required this.statusPengembalianSisa,
    required this.statusPengembalianHasil,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
        id: json["id"],
        userId: json["user_id"],
        category: json["category"],
        phone: json["phone"],
        instansi: json["instansi"] ?? '',
        noSurat: json["no_surat"] ?? '',
        fileSurat: json["file_surat"] ?? '',
        provinceId: json["province_id"],
        cityId: json["city_id"],
        districtId: json["district_id"],
        address: json["address"],
        statusPengembalianSisa: json["status_pengembalian_sisa"],
        statusPengembalianHasil: json["status_pengembalian_hasil"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "category": category,
        "phone": phone,
        "instansi": instansi,
        "no_surat": noSurat,
        "file_surat": fileSurat ?? '',
        "province_id": provinceId,
        "city_id": cityId,
        "district_id": districtId,
        "address": address,
        "status_pengembalian_sisa": statusPengembalianSisa,
        "status_pengembalian_hasil": statusPengembalianHasil,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

class Payment {
  final int id;
  final int transactionDetailId;
  final int userId;
  final String paymentMethod;
  final int paymentAmount;
  final String paymentStatus;
  final String? paymentLink;
  final String? paymentCode;
  final DateTime createdAt;
  final DateTime updatedAt;

  Payment({
    required this.id,
    required this.transactionDetailId,
    required this.userId,
    required this.paymentMethod,
    required this.paymentAmount,
    required this.paymentStatus,
    this.paymentLink,
    this.paymentCode,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
        id: json["id"],
        transactionDetailId: json["transaction_detail_id"],
        userId: json["user_id"],
        paymentMethod: json["payment_method"],
        paymentAmount: json["payment_amount"],
        paymentStatus: json["payment_status"],
        paymentLink: json["payment_link"],
        paymentCode: json["payment_code"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "transaction_detail_id": transactionDetailId,
        "user_id": userId,
        "payment_method": paymentMethod,
        "payment_amount": paymentAmount,
        "payment_status": paymentStatus,
        "payment_link": paymentLink ?? '',
        "payment_code": paymentCode ?? '',
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

import 'package:intl/intl.dart';

class SubmissionModel {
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
  late bool isExpanded = false;
  final String createdAt;
  final String updatedAt;
  final List<SubmissionDetail> details;
  final User? user; // Ubah menjadi nullable

  SubmissionModel({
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
    required this.details,
    this.user, // Bisa null
  });

  factory SubmissionModel.fromJson(Map<String, dynamic> json) {
    return SubmissionModel(
      id: json['id'],
      userId: json['user_id'],
      category: json['category'],
      phone: json['phone'],
      instansi: json['instansi'],
      noSurat: json['no_surat'],
      fileSurat: json['file_surat'],
      provinceId: json['province_id'],
      cityId: json['city_id'],
      districtId: json['district_id'],
      address: json['address'],
      statusPengembalianSisa: json['status_pengembalian_sisa'],
      statusPengembalianHasil: json['status_pengembalian_hasil'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      details: (json['details'] as List)
          .map((detail) => SubmissionDetail.fromJson(detail))
          .toList(),
      user: json['user'] != null
          ? User.fromJson(json['user'])
          : null, // Tangani null di sini
    );
  }
  String get formattedCreatedAt {
    if (createdAt.isEmpty) return "-";
    try {
      DateTime parsedDate = DateTime.parse(createdAt);
      return DateFormat("dd MMMM yyyy, HH:mm", "id_ID").format(parsedDate);
    } catch (e) {
      return createdAt; // Jika gagal parsing, kembalikan format asli
    }
  }
}

class User {
  final int id;
  final String name;
  final int roleId;
  final String email;
  final String? emailVerifiedAt;
  final String createdAt;
  final String updatedAt;

  User({
    required this.id,
    required this.name,
    required this.roleId,
    required this.email,
    this.emailVerifiedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      roleId: json['role_id'],
      email: json['email'],
      emailVerifiedAt: json['email_verified_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class SubmissionDetail {
  final int id;
  final int transactionId;
  final int parameterId;
  final String jenisBahanSampel;
  final int jumlahSampel;
  final String kondisiSampel;
  final String activity;
  final String status;
  final String createdAt;
  final String updatedAt;
  final Parameter parameter;

  SubmissionDetail({
    required this.id,
    required this.transactionId,
    required this.parameterId,
    required this.jenisBahanSampel,
    required this.jumlahSampel,
    required this.kondisiSampel,
    required this.activity,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.parameter,
  });

  factory SubmissionDetail.fromJson(Map<String, dynamic> json) {
    return SubmissionDetail(
      id: json['id'],
      transactionId: json['transaction_id'],
      parameterId: json['parameter_id'],
      jenisBahanSampel: json['jenis_bahan_sampel'],
      jumlahSampel: json['jumlah_sampel'],
      kondisiSampel: json['kondisi_sampel'],
      activity: json['activity'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      parameter: Parameter.fromJson(json['parameter']),
    );
  }
}

class Parameter {
  final int id;
  final String name;
  final int packageId;
  final String createdAt;
  final String updatedAt;
  final Package package;

  Parameter({
    required this.id,
    required this.name,
    required this.packageId,
    required this.createdAt,
    required this.updatedAt,
    required this.package,
  });

  factory Parameter.fromJson(Map<String, dynamic> json) {
    return Parameter(
      id: json['id'],
      name: json['name'],
      packageId: json['package_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      package: Package.fromJson(json['package']),
    );
  }
}

class Package {
  final int id;
  final String name;
  final String satuan;
  final int harga;
  final int? discount;
  final String? catatan;
  final int laboratoryId;
  final String createdAt;
  final String updatedAt;

  Package({
    required this.id,
    required this.name,
    required this.satuan,
    required this.harga,
    this.discount,
    this.catatan,
    required this.laboratoryId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Package.fromJson(Map<String, dynamic> json) {
    return Package(
      id: json['id'],
      name: json['name'],
      satuan: json['satuan'],
      harga: json['harga'],
      discount: json['discount'],
      catatan: json['catatan'],
      laboratoryId: json['laboratory_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

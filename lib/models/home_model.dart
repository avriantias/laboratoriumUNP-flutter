class HomeModel {
  final int totalTransactions;
  final Map<String, int> paymentStatus;
  final List<Transaction> transactions;

  HomeModel({
    required this.totalTransactions,
    required this.paymentStatus,
    required this.transactions,
  });

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    // Tangani payment_status jika list
    Map<String, int> paymentStatus = {};
    if (json["payment_status"] is List) {
      for (var item in json["payment_status"]) {
        paymentStatus[item["status"]] = item["jumlah"];
      }
    } else if (json["payment_status"] is Map) {
      paymentStatus = Map<String, int>.from(json["payment_status"]);
    }

    return HomeModel(
      totalTransactions: json["total_transactions"] ?? 0,
      paymentStatus: paymentStatus,
      transactions: (json["transaction"] as List<dynamic>? ?? [])
          .map((e) => Transaction.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class Transaction {
  final int id;
  final String category;
  final String phone;
  final String? instansi;
  final String address;
  final DateTime createdAt;
  final List<TransactionDetail> details;

  Transaction({
    required this.id,
    required this.category,
    required this.phone,
    this.instansi,
    required this.address,
    required this.createdAt,
    required this.details,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json["id"],
      category: json["category"],
      phone: json["phone"],
      instansi: json["instansi"],
      address: json["address"],
      createdAt: DateTime.parse(json["created_at"]), // Parsing created_at
      details: (json["details"] as List)
          .map((e) => TransactionDetail.fromJson(e))
          .toList(),
    );
  }
}

class TransactionDetail {
  final int id;
  final String jenisBahanSampel;
  final int jumlahSampel;
  final String status;
  final String kondisiSampel;
  final Parameter parameter;

  TransactionDetail({
    required this.id,
    required this.jenisBahanSampel,
    required this.jumlahSampel,
    required this.status,
    required this.kondisiSampel,
    required this.parameter,
  });

  factory TransactionDetail.fromJson(Map<String, dynamic> json) {
    return TransactionDetail(
      id: json["id"],
      jenisBahanSampel: json["jenis_bahan_sampel"],
      jumlahSampel: json["jumlah_sampel"],
      status: json["status"],
      kondisiSampel: json["kondisi_sampel"],
      parameter: Parameter.fromJson(json["parameter"]),
    );
  }
}

class Parameter {
  final int id;
  final String name;
  final Package package;

  Parameter({
    required this.id,
    required this.name,
    required this.package,
  });

  factory Parameter.fromJson(Map<String, dynamic> json) {
    return Parameter(
      id: json["id"],
      name: json["name"],
      package: Package.fromJson(json["package"]),
    );
  }
}

class Package {
  final int id;
  final String name;
  final String satuan;
  final int harga;

  Package({
    required this.id,
    required this.name,
    required this.satuan,
    required this.harga,
  });

  factory Package.fromJson(Map<String, dynamic> json) {
    return Package(
      id: json["id"],
      name: json["name"],
      satuan: json["satuan"],
      harga: json["harga"],
    );
  }
}

class Parameter {
  final String id;
  final String name;
  final String packageId;
  final int harga; // Tambahkan harga dari package

  Parameter({
    required this.id,
    required this.name,
    required this.packageId,
    required this.harga, // Tambahkan harga sebagai properti
  });

  factory Parameter.fromJson(Map<String, dynamic> json) {
    return Parameter(
      id: json["id"]?.toString() ?? "",
      name: json["name"] ?? "Unknown",
      packageId: json["package_id"]?.toString() ?? "",
      harga: json["package"]?["harga"] ?? 0, // Ambil harga dari package
    );
  }
}

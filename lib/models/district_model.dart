class District {
  final String id;
  final String code;
  final String cityCode;
  final String name;

  District({
    required this.id,
    required this.code,
    required this.cityCode,
    required this.name,
  });

  factory District.fromJson(Map<String, dynamic> json) {
    return District(
      id: json["id"] ?? "",
      code: json["code"] ?? "",
      cityCode: json["city_code"] ?? "",
      name: json["name"] ?? "",
    );
  }
}

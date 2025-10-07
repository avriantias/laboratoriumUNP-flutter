import 'package:laboratorium/models/district_model.dart';

class City {
  final String id;
  final String code;
  final String provinceCode;
  final String name;
  final List<District> districts;

  City({
    required this.id,
    required this.code,
    required this.provinceCode,
    required this.name,
    required this.districts,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json["id"] ?? "",
      code: json["code"] ?? "",
      provinceCode: json["province_code"] ?? "",
      name: json["name"] ?? "",
      districts: (json["districts"] as List?)
              ?.map((districtJson) => District.fromJson(districtJson))
              .toList() ??
          [],
    );
  }
}

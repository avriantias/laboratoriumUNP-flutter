import 'package:laboratorium/models/city_model.dart';

class Province {
  final String id;
  final String code;
  final String name;
  final List<City> cities;

  Province({
    required this.id,
    required this.code,
    required this.name,
    required this.cities,
  });

  factory Province.fromJson(Map<String, dynamic> json) {
    return Province(
      id: json["id"] ?? "",
      code: json["code"] ?? "",
      name: json["name"] ?? "",
      cities: (json["cities"] as List?)
              ?.map((cityJson) => City.fromJson(cityJson))
              .toList() ??
          [],
    );
  }
}

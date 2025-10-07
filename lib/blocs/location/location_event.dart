part of 'location_bloc.dart';

abstract class LocationEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchProvinces extends LocationEvent {}

class SelectProvince extends LocationEvent {
  final Province province;
  SelectProvince(this.province);
}

class SelectCity extends LocationEvent {
  final City city;
  SelectCity(this.city);
}

class SelectDistrict extends LocationEvent {
  final District district;
  SelectDistrict(this.district);
}

part of 'location_bloc.dart';

abstract class LocationState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LocationInitial extends LocationState {}

class ProvincesLoading extends LocationState {}

class ProvincesLoaded extends LocationState {
  final List<Province> provinces;
  final Province? selectedProvince;
  final City? selectedCity;
  final District? selectedDistrict;

  ProvincesLoaded({
    required this.provinces,
    this.selectedProvince,
    this.selectedCity,
    this.selectedDistrict,
  });

  @override
  List<Object?> get props =>
      [provinces, selectedProvince, selectedCity, selectedDistrict];
}

class LocationError extends LocationState {
  final String message;
  LocationError(this.message);
}

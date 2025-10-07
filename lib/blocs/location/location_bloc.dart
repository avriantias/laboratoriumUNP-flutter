import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:laboratorium/models/city_model.dart';
import 'package:laboratorium/models/district_model.dart';
import 'package:laboratorium/models/province_model.dart';
import 'package:laboratorium/services/location_service.dart';

part 'location_event.dart';
part 'location_state.dart';

class LocationBloc extends Bloc<LocationEvent, LocationState> {
  LocationBloc() : super(LocationInitial()) {
    on<FetchProvinces>((event, emit) async {
      emit(ProvincesLoading());
      try {
        final provinces = await LocationService.getProvinces();
        emit(ProvincesLoaded(provinces: provinces));
      } catch (e) {
        emit(LocationError(e.toString()));
      }
    });

    on<SelectProvince>((event, emit) {
      final currentState = state;
      if (currentState is ProvincesLoaded) {
        emit(ProvincesLoaded(
          provinces: currentState.provinces,
          selectedProvince: event.province,
        ));
      }
    });

    on<SelectCity>((event, emit) {
      final currentState = state;
      if (currentState is ProvincesLoaded) {
        emit(ProvincesLoaded(
          provinces: currentState.provinces,
          selectedProvince: currentState.selectedProvince,
          selectedCity: event.city,
        ));
      }
    });

    on<SelectDistrict>((event, emit) {
      final currentState = state;
      if (currentState is ProvincesLoaded) {
        emit(ProvincesLoaded(
          provinces: currentState.provinces,
          selectedProvince: currentState.selectedProvince,
          selectedCity: currentState.selectedCity,
          selectedDistrict: event.district,
        ));
      }
    });
  }
}

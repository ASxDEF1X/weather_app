import '../../../data/models/city_params_model.dart';

abstract class CityEvent {}

class SearchCityEvent extends CityEvent {
  final CityParamsModel params;

  SearchCityEvent({required this.params});
}

class GetWeatherEvent extends CityEvent {
  final double lat;
  final double lon;
  final String cityName;

  GetWeatherEvent({
    required this.lat,
    required this.lon,
    required this.cityName,
  });
}

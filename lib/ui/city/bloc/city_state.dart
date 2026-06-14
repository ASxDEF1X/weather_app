import '../../../data/models/city_model.dart';
import '../../../data/models/weather_model.dart';

abstract class CityState {}

class InitialCityState extends CityState {}

class LoadingCityState extends CityState {}

class LoadedCitiesState extends CityState {
  final List<CityModel> citiesList;

  LoadedCitiesState({required this.citiesList});
}

class LoadedWeatherState extends CityState {
  final WeatherModel weather;
  final String cityName;

  LoadedWeatherState({
    required this.weather,
    required this.cityName,
  });
}

class ErrorCityState extends CityState {
  final String message;

  ErrorCityState({required this.message});
}

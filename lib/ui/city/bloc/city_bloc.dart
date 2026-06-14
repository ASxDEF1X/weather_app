import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/api_service.dart';
import '../../../data/weather_api_service.dart';
import 'city_event.dart';
import 'city_state.dart';

class CityBloc extends Bloc<CityEvent, CityState> {
  final ApiService _apiService;
  final WeatherApiService _weatherApiService;

  CityBloc({
    required ApiService apiService,
    required WeatherApiService weatherApiService,
  })  : _apiService = apiService,
        _weatherApiService = weatherApiService,
        super(InitialCityState()) {
    on<SearchCityEvent>(_onSearchCity);
    on<GetWeatherEvent>(_onGetWeather);
  }

  Future<void> _onSearchCity(
    SearchCityEvent event,
    Emitter<CityState> emit,
  ) async {
    emit(LoadingCityState());
    try {
      final cities = await _apiService.searchCities(event.params);
      emit(LoadedCitiesState(citiesList: cities));
    } catch (e) {
      emit(ErrorCityState(message: e.toString()));
    }
  }

  Future<void> _onGetWeather(
    GetWeatherEvent event,
    Emitter<CityState> emit,
  ) async {
    emit(LoadingCityState());
    try {
      final weather = await _weatherApiService.getWeather(event.lat, event.lon);
      emit(LoadedWeatherState(weather: weather, cityName: event.cityName));
    } catch (e) {
      emit(ErrorCityState(message: e.toString()));
    }
  }
}

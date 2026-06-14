import 'package:dio/dio.dart';
import 'models/weather_model.dart';

class WeatherApiService {
  final Dio _dio = Dio();
  static const String _baseUrl = 'https://api.open-meteo.com/v1';

  Future<WeatherModel> getWeather(double lat, double lon) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/forecast',
        queryParameters: {
          'latitude': lat,
          'longitude': lon,
          'current_weather': true,
        },
      );

      return WeatherModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Ошибка получения погоды: $e');
    }
  }
}

import 'package:dio/dio.dart';
import 'models/city_model.dart';
import 'models/city_params_model.dart';

class ApiService {
  final Dio _dio = Dio();
  static const String _baseUrl = 'https://nominatim.openstreetmap.org';

  Future<List<CityModel>> searchCities(CityParamsModel params) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/search',
        queryParameters: {
          'q': params.searchText,
          'format': params.format,
        },
        options: Options(
          headers: {
            'User-Agent': 'FlutterWeatherApp/1.0',
          },
        ),
      );

      final List<dynamic> data = response.data as List<dynamic>;
      return data
          .map((json) => CityModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Ошибка поиска города: $e');
    }
  }
}

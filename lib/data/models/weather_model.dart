class WeatherModel {
  final double temperature;
  final double windspeed;
  final int weathercode;

  WeatherModel({
    required this.temperature,
    required this.windspeed,
    required this.weathercode,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final cw = json['current_weather'] as Map<String, dynamic>;
    return WeatherModel(
      temperature: (cw['temperature'] as num).toDouble(),
      windspeed: (cw['windspeed'] as num).toDouble(),
      weathercode: (cw['weathercode'] as num).toInt(),
    );
  }
}

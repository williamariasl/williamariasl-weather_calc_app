class WeatherModel {
  final String city;
  final double temperature;
  final int humidity;
  final double windSpeed;
  final double feelsLike;
  final int precipitationPercent;

  WeatherModel({
    required this.city,
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
    required this.feelsLike,
    required this.precipitationPercent,
  });
}

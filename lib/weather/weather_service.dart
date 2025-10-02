import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  final String apiKey = 'c7d6e3460d209e5ea3cd61c81884e3ba';

  Future<WeatherModel> fetchWeather(String city) async {
    if (city.isEmpty) throw Exception('Ciudad vacía');
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$city&units=metric&appid=$apiKey',
    );
    final res = await http.get(url).timeout(const Duration(seconds: 10));
    if (res.statusCode != 200)
      throw Exception('Error al obtener datos: ${res.statusCode}');

    final json = jsonDecode(res.body) as Map<String, dynamic>;
    final main = json['main'] as Map<String, dynamic>?;
    final wind = json['wind'] as Map<String, dynamic>?;
    final clouds = json['clouds'] as Map<String, dynamic>?;

    int precipPercent = 0;
    if (json.containsKey('rain')) {
      precipPercent = 100;
    } else if (clouds != null && clouds.containsKey('all')) {
      precipPercent = (clouds['all'] as int).clamp(0, 100);
    }

    return WeatherModel(
      city: json['name'] as String? ?? city,
      temperature: (main?['temp'] as num?)?.toDouble() ?? 0.0,
      humidity: (main?['humidity'] as num?)?.toInt() ?? 0,
      windSpeed: (wind?['speed'] as num?)?.toDouble() ?? 0.0,
      feelsLike: (main?['feels_like'] as num?)?.toDouble() ?? 0.0,
      precipitationPercent: precipPercent,
    );
  }
}

import 'package:flutter/material.dart';
import 'weather_service.dart';
import '../models/weather_model.dart';

class WeatherView extends StatefulWidget {
  const WeatherView({super.key});

  @override
  State<WeatherView> createState() => _WeatherViewState();
}

class _WeatherViewState extends State<WeatherView> {
  final TextEditingController _cityCtrl = TextEditingController(text: 'Bogota');
  bool _loading = false;
  WeatherModel? _weather;
  String? _error;

  Future<void> _fetch() async {
    setState(() {
      _loading = true;
      _error = null;
      _weather = null;
    });
    try {
      final svc = WeatherService();
      final w = await svc.fetchWeather(_cityCtrl.text.trim());
      setState(() => _weather = w);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _cityCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _cityCtrl,
            decoration: const InputDecoration(labelText: 'Ciudad'),
          ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: _fetch,
            icon: const Icon(Icons.search),
            label: const Text('Buscar'),
          ),
          const SizedBox(height: 12),
          if (_loading) const Center(child: CircularProgressIndicator()),
          if (_error != null)
            Card(
              color: Colors.red.shade50,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text('Error: $_error'),
              ),
            ),
          if (_weather != null) _buildWeatherCard(_weather!),
        ],
      ),
    );
  }

  Widget _buildWeatherCard(WeatherModel w) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  w.city,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${w.temperature.toStringAsFixed(1)} °C',
                  style: const TextStyle(fontSize: 20),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                _metric(Icons.opacity, 'Humedad', '${w.humidity}%'),
                _metric(Icons.air, 'Viento', '${w.windSpeed} m/s'),
                _metric(Icons.thermostat, 'Sensación', '${w.feelsLike} °C'),
                _metric(
                  Icons.grain,
                  'Precipitación',
                  '${w.precipitationPercent}%',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _metric(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 12)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }
}

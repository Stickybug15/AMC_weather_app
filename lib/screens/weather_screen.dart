import 'package:flutter/material.dart';
import '../models/weather.dart'; // Note the '../' to go up one folder

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  // Use your actual API Key here
  final String apiKey = '9ffeef7c8dd5217ca09ea62aa597bba7';
  Weather? _weather;
  bool _isLoading = false;

  void _fetchWeather() async {
    setState(() => _isLoading = true);

    try {
      // Simulation of API call
      await Future.delayed(const Duration(seconds: 1));

      final mockJson = {
        "name": "Manila",
        "main": {"temp": 30.5, "humidity": 70},
        "weather": [{"main": "Clouds", "description": "broken clouds"}],
        "wind": {"speed": 4.12}
      };

      setState(() {
        _weather = Weather.fromJson(mockJson);
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Weather Manila"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : _weather == null
            ? const Text("Tap refresh to see weather")
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_weather!.city,
                style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            Text("${_weather!.temperature.round()}°C",
                style: const TextStyle(fontSize: 64)),
            Text(_weather!.mainCondition,
                style: const TextStyle(fontSize: 24, color: Colors.grey)),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _DetailTile(label: "Humidity", value: "${_weather!.humidity}%"),
                _DetailTile(label: "Wind", value: "${_weather!.windspeed} m/s"),
              ],
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _fetchWeather,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  final String label;
  final String value;
  const _DetailTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.blueGrey)),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

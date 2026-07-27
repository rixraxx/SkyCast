import 'package:flutter/material.dart';

import '../models/weather.dart';
import '../services/weather_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService weatherService = WeatherService();

  final TextEditingController cityController = TextEditingController();

  Weather? weather;

  bool isLoading = false;

  Future<void> fetchWeather() async {
    if (cityController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter a city name"),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final result = await weatherService.getWeather(
        cityController.text.trim(),
      );

      setState(() {
        weather = result;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Could not fetch weather.\n$e"),
        ),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
  
  IconData getWeatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return Icons.wb_sunny;

      case 'clouds':
        return Icons.cloud;

      case 'rain':
        return Icons.water_drop;

      case 'drizzle':
        return Icons.grain;

      case 'thunderstorm':
        return Icons.thunderstorm;

      case 'snow':
        return Icons.ac_unit;

      case 'mist':
      case 'fog':
      case 'haze':
        return Icons.cloud;

      default:
        return Icons.wb_cloudy;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
          children: [
            TextField(
              controller: cityController,
              decoration: const InputDecoration(
                hintText: "Enter City Name",
                prefixIcon: Icon(Icons.location_city),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: fetchWeather,
                child: const Text("Search"),
              ),
            ),

            const SizedBox(height: 40),

            if (isLoading)
              const CircularProgressIndicator(),

            if (weather != null) ...[
              const SizedBox(height: 20),

              Icon(
                getWeatherIcon(weather!.mainCondition),
                size: 120,
                color: Colors.orange,
              ),

              const SizedBox(height: 20),

              Text(
                weather!.cityName,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                "${weather!.temperature}°C",
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                weather!.description,
                style: const TextStyle(
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Humidity: ${weather!.humidity}%",
                style: const TextStyle(fontSize: 18),
              ),

              Text(
                "Wind Speed: ${weather!.windSpeed} m/s",
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ],
        ),
      ),
    ),
    );
  }
}
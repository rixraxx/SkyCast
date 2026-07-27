import 'package:flutter/material.dart';

import '../models/weather.dart';

class WeatherCard extends StatelessWidget {
  final Weather weather;
  final IconData icon;

  const WeatherCard({
    super.key,
    required this.weather,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(
              icon,
              size: 100,
              color: Colors.orange,
            ),

            const SizedBox(height: 20),

            Text(
              weather.cityName,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              "${weather.temperature.toStringAsFixed(1)}°C",
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              weather.description,
              style: const TextStyle(
                fontSize: 20,
              ),
            ),

            const Divider(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    const Icon(Icons.water_drop, color: Colors.blue),
                    const SizedBox(height: 5),
                    Text("${weather.humidity}%"),
                  ],
                ),
                Column(
                  children: [
                    const Icon(Icons.air, color: Colors.grey),
                    const SizedBox(height: 5),
                    Text("${weather.windSpeed} m/s"),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
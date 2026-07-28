import 'package:flutter/material.dart';

import '../models/weather.dart';
import 'weather_info_tile.dart';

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
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.4),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 30,
          vertical: 35,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 120,
              color: Colors.orange,
            ),

            const SizedBox(height: 20),

            Text(
              weather.cityName,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              "${weather.temperature.toStringAsFixed(1)}°C",
              style: const TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              weather.description,
              style: const TextStyle(
                fontSize: 22,
              ),
            ),

            const Divider(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                WeatherInfoTile(
                  icon: Icons.water_drop,
                  label: "Humidity",
                  value: "${weather.humidity}%",
                  iconColor: Colors.blue,
                ),

                WeatherInfoTile(
                  icon: Icons.air,
                  label: "Wind",
                  value: "${weather.windSpeed} m/s",
                  iconColor: Colors.grey,
                ),

                WeatherInfoTile(
                  icon: Icons.device_thermostat,
                  label: "Feels Like",
                  value: "${weather.feelsLike}°C",
                  iconColor: Colors.redAccent,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
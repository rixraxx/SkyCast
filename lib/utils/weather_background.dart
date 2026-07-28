import 'package:flutter/material.dart';

class WeatherBackground {
  static LinearGradient getGradient(String? condition) {
    switch (condition?.toLowerCase()) {
      case "clear":
        return const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF56CCF2),
            Color(0xFF2F80ED),
          ],
        );

      case "clouds":
        return const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFBDC3C7),
            Color(0xFF2C3E50),
          ],
        );

      case "rain":
      case "drizzle":
        return const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF4B79A1),
            Color(0xFF283E51),
          ],
        );

      case "thunderstorm":
        return const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF232526),
            Color(0xFF414345),
          ],
        );

      case "snow":
        return const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFE6DADA),
            Color(0xFF274046),
          ],
        );

      default:
        return const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF4FACFE),
            Color(0xFF00F2FE),
          ],
        );
    }
  }
}
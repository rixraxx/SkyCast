import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import '../models/weather.dart';

class WeatherService {
  final String apiKey = dotenv.env['OPENWEATHER_API_KEY']!;

  Future<Weather> getWeather(String city) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      return Weather.fromJson(json);
    } else {
      throw Exception('Failed to load weather');
    }
  }
}
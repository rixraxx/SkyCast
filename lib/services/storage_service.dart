import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String recentCitiesKey = "recent_cities";

  Future<List<String>> getRecentCities() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(recentCitiesKey) ?? [];
  }

  Future<void> saveCity(String city) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> cities =
        prefs.getStringList(recentCitiesKey) ?? [];

    cities.remove(city);

    cities.insert(0, city);

    if (cities.length > 5) {
      cities = cities.sublist(0, 5);
    }

    await prefs.setStringList(recentCitiesKey, cities);
  }
}
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather_data.dart';

class StorageService {
  static const String _weatherKey = 'last_weather_data';

  // Save weather data to local storage
  static Future<void> saveWeatherData(WeatherData data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = json.encode(data.toJson());
      await prefs.setString(_weatherKey, jsonString);
    } catch (e) {
      print('Error saving weather data: $e');
    }
  }

  // Load weather data from local storage
  static Future<WeatherData?> loadWeatherData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_weatherKey);

      if (jsonString != null) {
        final jsonData = json.decode(jsonString);
        return WeatherData(
          temperature: jsonData['temperature'],
          windSpeed: jsonData['windSpeed'],
          weatherCode: jsonData['weatherCode'],
          lastUpdated: jsonData['lastUpdated'],
          isCached: true,
        );
      }
    } catch (e) {
      print('Error loading weather data: $e');
    }
    return null;
  }

  // Clear cached data
  static Future<void> clearCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_weatherKey);
    } catch (e) {
      print('Error clearing cache: $e');
    }
  }
}
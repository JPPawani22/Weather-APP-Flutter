import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_data.dart';

class WeatherService {
  // Calculate coordinates from index
  static Map<String, double> calculateCoordinates(String index) {
    if (index.length < 4) {
      throw Exception('Index must be at least 4 characters');
    }

    // Extract first two and next two digits
    final firstTwo = int.parse(index.substring(0, 2));
    final nextTwo = int.parse(index.substring(2, 4));

    // Calculate lat/lon
    final lat = 5 + (firstTwo / 10.0);
    final lon = 79 + (nextTwo / 10.0);

    return {'lat': lat, 'lon': lon};
  }

  // Build API URL
  static String buildApiUrl(double lat, double lon) {
    return 'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current_weather=true';
  }

  // Fetch weather data
  static Future<WeatherData> fetchWeather(String index) async {
    try {
      // Calculate coordinates
      final coords = calculateCoordinates(index);
      final lat = coords['lat']!;
      final lon = coords['lon']!;

      // Build URL
      final url = buildApiUrl(lat, lon);

      // Make API call with timeout
      final response = await http.get(
        Uri.parse(url),
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Connection timeout - Please check your internet');
        },
      );

      // Check response status
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return WeatherData.fromJson(jsonData);
      } else {
        throw Exception('Failed to load weather: ${response.statusCode}');
      }
    } catch (e) {
      // Re-throw with user-friendly message
      if (e.toString().contains('SocketException')) {
        throw Exception('No internet connection');
      } else if (e.toString().contains('FormatException')) {
        throw Exception('Invalid response from server');
      } else {
        throw Exception('Error: ${e.toString()}');
      }
    }
  }
}
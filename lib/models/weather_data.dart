class WeatherData {
  final double temperature;
  final double windSpeed;
  final int weatherCode;
  final String lastUpdated;
  final bool isCached;

  WeatherData({
    required this.temperature,
    required this.windSpeed,
    required this.weatherCode,
    required this.lastUpdated,
    this.isCached = false,
  });

  // JSON → Object (Deserialization)
  factory WeatherData.fromJson(Map<String, dynamic> json) {
    final currentWeather = json['current_weather'];
    return WeatherData(
      temperature: currentWeather['temperature']?.toDouble() ?? 0.0,
      windSpeed: currentWeather['windspeed']?.toDouble() ?? 0.0,
      weatherCode: currentWeather['weathercode'] ?? 0,
      lastUpdated: DateTime.now().toIso8601String(),
      isCached: false,
    );
  }

  // Object → JSON (Serialization)
  Map<String, dynamic> toJson() {
    return {
      'temperature': temperature,
      'windSpeed': windSpeed,
      'weatherCode': weatherCode,
      'lastUpdated': lastUpdated,
    };
  }

  // Create cached version
  WeatherData copyWithCached() {
    return WeatherData(
      temperature: temperature,
      windSpeed: windSpeed,
      weatherCode: weatherCode,
      lastUpdated: lastUpdated,
      isCached: true,
    );
  }
}
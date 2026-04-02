import 'package:dio/dio.dart';

class WeatherRepository {
  final Dio _dio = Dio();

  Future<Map<String, dynamic>> getWeatherData(double lat, double lon) async {
    try {
      final response = await _dio.get(
        'https://api.open-meteo.com/v1/forecast',
        queryParameters: {
          'latitude': lat,
          'longitude': lon,
          'current_weather': true,
        },
      );

      if (response.statusCode == 200) {
        final current = response.data['current_weather'];
        return {
          'temp': (current['temperature'] as num).toDouble(),
          'condition': _mapWeatherCode(current['weathercode']),
        };
      } else {
        throw Exception("Failed to load weather");
      }
    } catch (e) {
      throw Exception("Network Error: $e");
    }
  }

  String _mapWeatherCode(int code) {
    if (code == 0) return "Clear sky";
    if (code <= 3) return "Partly cloudy";
    if (code <= 48) return "Foggy";
    if (code <= 57) return "Drizzle";
    if (code <= 67) return "Rain";
    if (code <= 77) return "Snow";
    if (code <= 82) return "Rain showers";
    if (code <= 86) return "Snow showers";
    if (code <= 99) return "Thunderstorm";
    return "Unknown";
  }
}

import 'package:flutter/foundation.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {
  //static constant
  static const String apiKey = 'b0749aa7869e3ae3bf8a7e0c9d99ee24';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    try {
        String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

        if (kIsWeb) {
          url = 'https://corsproxy.io/?${Uri.encodeComponent(url)}';
        }

      final http.Response response = await http.get(Uri.parse(url),
        headers: {'Content-Type' : 'application/json'},
      );
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      }
      else if (response.statusCode == 404) {
        throw Exception('City not found. Please check the spelling');
      }
      else {
        throw Exception('Failed to load weather. Status: ${response.statusCode}');
      }
    }
    catch (e) {
      throw Exception('Failde to load weather: $e');
    }
  }
}
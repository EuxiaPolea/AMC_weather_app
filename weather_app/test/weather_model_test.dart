import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart'; // Adjust this import if your path is different

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a valid JSON from OpenWeatherMap API', () {
      // 1. Arrange
      // A realistic JSON response sample for Manila, PH, from the OpenWeatherMap API.
      const String jsonString = '''
      {
        "coord": {
          "lon": 120.9822,
          "lat": 14.6042
        },
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 30.25,
          "feels_like": 35.25,
          "temp_min": 29.87,
          "temp_max": 30.25,
          "pressure": 1009,
          "humidity": 66
        },
        "visibility": 10000,
        "wind": {
          "speed": 2.57,
          "deg": 70
        },
        "clouds": {
          "all": 75
        },
        "dt": 1678886400,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1678831545,
          "sunset": 1678875202
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      // 2. Act
      // Call the factory method to create a Weather object.
      final Weather weather = Weather.fromJson(jsonMap);

      // 3. Assert
      // Verify that the Weather object's properties match the JSON data.
      expect(weather, isA<Weather>());
      expect(weather.city, 'Manila');
      expect(weather.temperature, 30.25);
      expect(weather.description, 'Clouds');
      expect(weather.humidity, 66);
      expect(weather.windSpeed, 2.57);
    });

    test('should handle missing data by using default values', () {
      // 1. Arrange
      // A JSON response where key fields are missing.
      const String jsonString = '''
      {
        "coord": {
          "lon": 120.9822,
          "lat": 14.6042
        },
        "weather": [
          {}
        ],
        "main": {},
        "wind": {}
      }
      ''';

      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      // 2. Act
      final Weather weather = Weather.fromJson(jsonMap);

      // 3. Assert
      // Verify that the factory method correctly applied the default fallback values.
      expect(weather.city, 'Unknown');
      expect(weather.temperature, 0.0);
      expect(weather.description, 'Unknown');
      expect(weather.humidity, 0);
      expect(weather.windSpeed, 0.0);
    });
  });
}

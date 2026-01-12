
import 'package:flutter_test/flutter_test.dart';

// Adjust this import path if your project name is different
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model - fromJson', () {
    test(
        'should return a valid Weather model from Manila OpenWeatherMap JSON', () {
      // 1. Arrange: Create a realistic JSON sample for Manila
      final Map<String, dynamic> jsonMap = {
        "coord": {"lon": 120.9822, "lat": 14.5995},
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
          "temp": 30.5,
          // Note: your app likely converts Kelvin to Celsius or uses units=metric
          "feels_like": 35.2,
          "temp_min": 29.0,
          "temp_max": 31.0,
          "pressure": 1010,
          "humidity": 70
        },
        "visibility": 10000,
        "wind": {"speed": 4.12, "deg": 80},
        "clouds": {"all": 75},
        "dt": 1672531200,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1672481000,
          "sunset": 1672523000
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      };

      // 2. Act: Call the fromJson method
      final result = Weather.fromJson(jsonMap);

      // 3. Assert: Check if the fields were parsed correctly
      // Note: Adjust the property names (cityName, temperature, etc.)
      // based on your actual Weather model definition.
      expect(result.city, 'Manila');

      // If your model stores temperature as a double or int
      expect(result.temperature, 30.5);

      // If your model captures the main condition (e.g., 'Clouds')
      expect('Clouds', result.description);
    });

    test('should handle edge cases or missing fields if necessary', () {
      // You can add more tests here to see how your model handles
      // empty strings or null values if your API allows them.
    });
  });
}

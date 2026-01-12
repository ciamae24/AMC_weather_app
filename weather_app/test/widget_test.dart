import "dart:convert";
import 'package:flutter_test/flutter_test.dart' show expect, group, isA, test;
import 'package:weather_app/models/weather.dart'; // Adjust the import path if necessary


void main() {
  group('Weather Model Test', () {
    test('Weather.fromJson should correctly parse a valid JSON object', () {
      // 1. Arrange: A realistic JSON sample for Manila from the OpenWeatherMap API.
      const String jsonString = '''
     {
       "coord": {
         "lon": 120.9822,
         "lat": 14.6042
       },
       "weather": [
         {
           "id": 801,
           "main": "Clouds",
           "description": "few clouds",
           "icon": "02d"
         }
       ],
       "base": "stations",
       "main": {
         "temp": 31.91,
         "feels_like": 38.91,
         "temp_min": 30.94,
         "temp_max": 32.21,
         "pressure": 1009,
         "humidity": 71
       },
       "visibility": 10000,
       "wind": {
         "speed": 2.57,
         "deg": 220
       },
       "clouds": {
         "all": 20
       },
       "dt": 1678936800,
       "sys": {
         "type": 1,
         "id": 8160,
         "country": "PH",
         "sunrise": 1678831341,
         "sunset": 1678874872
       },
       "timezone": 28800,
       "id": 1701668,
       "name": "Manila",
       "cod": 200
     }
     ''';


      final Map<String, dynamic> jsonData = jsonDecode(jsonString);


      // 2. Act: Call the fromJson factory constructor to create a Weather object.
      final weather = Weather.fromJson(jsonData);


      // 3. Assert: Verify that the object's properties match the JSON data.
      expect(weather, isA<Weather>());
      expect(weather.city, 'Manila');
      expect(weather.temperature, 31.91);
      expect(weather.mainCondition, 'Clouds');
    });
  });
}

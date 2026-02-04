import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:projectcardsgame/models/weather.dart';

void main() {
  test('Weather.fromJson parses correctly', () {
    final sample = '''
    {
      "name": "TestCity",
      "main": {"temp": 12.34, "humidity": 77},
      "weather": [{"description": "clear sky", "icon": "01d"}],
      "wind": {"speed": 3.5}
    }
    ''';

    final map = jsonDecode(sample) as Map<String, dynamic>;
    final weather = Weather.fromJson(map);

    expect(weather.city, 'TestCity');
    expect(weather.tempC, 12.34);
    expect(weather.description, 'clear sky');
    expect(weather.icon, '01d');
    expect(weather.humidity, 77);
    expect(weather.windSpeed, 3.5);
  });
}

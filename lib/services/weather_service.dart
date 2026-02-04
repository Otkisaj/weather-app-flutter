import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/weather.dart';

class WeatherService {
  static String get _apiKey {
    try {
      return dotenv.env['OPENWEATHER_API_KEY'] ?? '';
    } catch (e) {
      return '';
    }
  }

  static bool get hasApiKey => _apiKey.isNotEmpty;

  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5/weather';
  static const String _geoUrl = 'https://api.openweathermap.org/geo/1.0/direct';

  void _ensureApiKey() {
    if (_apiKey.isEmpty) {
      throw Exception('API key not set. Please add OPENWEATHER_API_KEY to .env');
    }
  }

  // Szukanie sugestii miast na całym świecie
  Future<List<String>> fetchCitySuggestions(String query) async {
    if (query.length < 3) return []; // Zaczynamy szukać od 3 znaków
    _ensureApiKey();
    
    final uri = Uri.parse('$_geoUrl?q=${Uri.encodeComponent(query)}&limit=5&appid=$_apiKey');
    final res = await http.get(uri);

    if (res.statusCode == 200) {
      final List<dynamic> data = jsonDecode(res.body);
      return data.map((item) {
        final name = item['name'];
        final country = item['country'];
        final state = item['state'];
        return state != null ? '$name, $state, $country' : '$name, $country';
      }).toList();
    }
    return [];
  }

  Future<Weather> fetchByCity(String city) async {
    _ensureApiKey();
    // Jeśli nazwa zawiera przecinki (z sugestii), bierzemy tylko pierwszy człon (nazwę miasta)
    final cityName = city.split(',')[0].trim();
    final uri = Uri.parse('$_baseUrl?q=${Uri.encodeComponent(cityName)}&units=metric&lang=pl&appid=$_apiKey');
    final res = await http.get(uri);

    if (res.statusCode == 200) {
      final json = jsonDecode(res.body) as Map<String, dynamic>;
      return Weather.fromJson(json);
    } else {
      throw Exception('Nie udało się załadować pogody dla miasta');
    }
  }

  Future<Weather> fetchByLocation(double lat, double lon) async {
    _ensureApiKey();
    final uri = Uri.parse('$_baseUrl?lat=$lat&lon=$lon&units=metric&lang=pl&appid=$_apiKey');
    final res = await http.get(uri);

    if (res.statusCode == 200) {
      final json = jsonDecode(res.body) as Map<String, dynamic>;
      return Weather.fromJson(json);
    } else {
      throw Exception('Nie udało się załadować pogody dla lokalizacji');
    }
  }
}

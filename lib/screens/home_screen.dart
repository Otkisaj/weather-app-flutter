import 'dart:async';
import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../services/weather_service.dart';
import '../utils/location_helper.dart';
import '../widgets/weather_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _cityController = TextEditingController();
  final WeatherService _service = WeatherService();
  Weather? _weather;
  String? _error;
  bool _loading = false;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchByCity("Warszawa");
    });
  }

  Future<Iterable<String>> _debouncedFetchSuggestions(String text) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    final completer = Completer<Iterable<String>>();
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      try {
        final suggestions = await _service.fetchCitySuggestions(text);
        if (!completer.isCompleted) completer.complete(suggestions);
      } catch (e) {
        if (!completer.isCompleted) completer.complete(const []);
      }
    });
    return completer.future;
  }

  void _fetchByCity(String city) async {
    if (city.trim().isEmpty) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final w = await _service.fetchByCity(city);
      setState(() {
        _weather = w;
        _cityController.text = w.city;
      });
    } catch (e) {
      setState(() {
        _error = 'Błąd pobierania danych';
        _weather = null;
      });
    } finally {
      setState(() => _loading = false);
    }
  }

  void _fetchByLocation() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final pos = await LocationHelper.getCurrentPosition();
      final w = await _service.fetchByLocation(pos.latitude, pos.longitude);
      setState(() {
        _weather = w;
        _cityController.text = w.city;
      });
    } catch (e) {
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _weather = null;
      });
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _cityController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(
        title: const Text('Pogoda', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Autocomplete<String>(
              optionsBuilder: (value) => _debouncedFetchSuggestions(value.text),
              onSelected: (selection) => _fetchByCity(selection),
              fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: InputDecoration(
                    labelText: 'Wpisz miasto',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _loading ? null : () => _fetchByCity(_cityController.text),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade600,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    child: const Text('Szukaj'),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _loading ? null : _fetchByLocation,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blue.shade600,
                    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    side: BorderSide(color: Colors.blue.shade100),
                  ),
                  child: const Icon(Icons.my_location),
                ),
              ],
            ),
            const SizedBox(height: 30),
            if (_loading) const CircularProgressIndicator(),
            if (_error != null)
              Text(_error!, style: const TextStyle(color: Colors.red), textAlign: TextAlign.center),
            if (_weather != null && !_loading)
              WeatherCard(weather: _weather!),
          ],
        ),
      ),
    );
  }
}

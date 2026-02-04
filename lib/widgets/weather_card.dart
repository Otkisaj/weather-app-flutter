import 'package:flutter/material.dart';
import '../models/weather.dart';

class WeatherCard extends StatelessWidget {
  final Weather weather;
  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final iconUrl = 'https://openweathermap.org/img/wn/${weather.icon}@4x.png';

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85), // Чуть прозрачный белый
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            weather.city,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 5),
          Image.network(iconUrl, width: 100, height: 100),
          Text(
            '${weather.tempC.toStringAsFixed(1)}°C',
            style: const TextStyle(
              fontSize: 58,
              fontWeight: FontWeight.w300,
              color: Colors.black,
            ),
          ),
          Text(
            weather.description.toUpperCase(),
            style: TextStyle(
              fontSize: 13,
              letterSpacing: 1.1,
              color: Colors.blueGrey.shade700,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Divider(color: Colors.blue.withOpacity(0.1)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildWeatherDetail('Odczuwalna', '${weather.feelsLikeC.toStringAsFixed(1)}°C', Icons.thermostat),
              _buildWeatherDetail('Wilgotność', '${weather.humidity}%', Icons.water_drop),
              _buildWeatherDetail('Wiatr', '${weather.windSpeed} m/s', Icons.air),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherDetail(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue.shade600, size: 18),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 14)),
        Text(label, style: const TextStyle(color: Colors.black54, fontSize: 10)),
      ],
    );
  }
}

class Weather {
  final String city;
  final double tempC;
  final double feelsLikeC; // Новое поле
  final String description;
  final String icon;
  final int humidity;
  final double windSpeed;
  final String mainCondition; // Для определения фона

  Weather({
    required this.city,
    required this.tempC,
    required this.feelsLikeC,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
    required this.mainCondition,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    final name = json['name'] as String? ?? '';
    final main = json['main'] as Map<String, dynamic>? ?? {};
    final weatherList = json['weather'] as List<dynamic>? ?? [];
    final weather = weatherList.isNotEmpty ? weatherList[0] as Map<String, dynamic> : {};

    return Weather(
      city: name,
      tempC: (main['temp'] as num?)?.toDouble() ?? 0.0,
      feelsLikeC: (main['feels_like'] as num?)?.toDouble() ?? 0.0,
      description: (weather['description'] as String?) ?? '',
      icon: (weather['icon'] as String?) ?? '01d',
      mainCondition: (weather['main'] as String?) ?? 'Clear',
      humidity: (main['humidity'] as int?) ?? 0,
      windSpeed: (json['wind'] != null && json['wind']['speed'] != null)
          ? (json['wind']['speed'] as num).toDouble()
          : 0.0,
    );
  }
}

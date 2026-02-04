import 'dart:async';

import 'package:geolocator/geolocator.dart';

class LocationHelper {
  // Pobiera aktualną pozycję, prosząc o uprawnienia w razie potrzeby
  static Future<Position> getCurrentPosition({Duration timeout = const Duration(seconds: 10)}) async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Rzucamy wyjątek z komunikatem dla użytkownika
      throw Exception('Usługi lokalizacji są wyłączone. Włącz je w ustawieniach telefonu.');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Użytkownik odmówił dostępu
        throw Exception('Odmówiono dostępu do lokalizacji. Spróbuj ponownie.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Użytkownik trwale zablokował dostęp, potrzebna interwencja w ustawieniach
      throw Exception('Dostęp do lokalizacji zablokowany. Zmień to w ustawieniach aplikacji.');
    }

    // Jeśli wszystko jest ok, pobieramy pozycję
    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      ).timeout(timeout);
    } on TimeoutException {
      // Jeśli czas minął
      throw Exception('Nie udało się pobrać lokalizacji. Sprawdź sygnał GPS.');
    } catch (e) {
      // Inne błędy
      throw Exception('Wystąpił nieznany błąd lokalizacji.');
    }
  }
}

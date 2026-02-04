# Pogoda App ☁️

Nowoczesna aplikacja pogodowa zbudowana we Flutterze, która pozwala sprawdzać warunki atmosferyczne w dowolnym miejscu na świecie.

## Funkcje (Features)
- **Globalne wyszukiwanie**: Dynamiczne podpowiedzi miast z całego świata dzięki OpenWeather Geocoding API.
- **Lokalizacja**: Szybkie sprawdzanie pogody w Twojej obecnej lokalizacji jednym kliknięciem.
- **Pełna polska lokalizacja**: Interfejs oraz opisy zjawisk pogodowych są w całości w języku polskim.
- **Nowoczesny Design**: Przejrzysty interfejs w stylu Glassmorphism z dynamicznymi akcentami.
- **Szczegółowe dane**: Temperatura odczuwalna, wilgotność oraz prędkość wiatru.

---

## Instalacja i Konfiguracja (Setup)

### 1. Konfiguracja klucza API
Aplikacja wymaga klucza API z serwisu [OpenWeatherMap](https://openweathermap.org/).
1. Zarejestruj się i pobierz swój **API Key**.
2. W głównym folderze projektu utwórz plik `.env` (na podstawie `.env.example`).
3. Dodaj swój klucz в pliku `.env`:
   ```env
   OPENWEATHER_API_KEY=twoj_klucz_tutaj
   ```

### 2. Uruchomienie
Pobierz zależności i uruchom aplikację:
```bash
flutter pub get
flutter run
```

---

## Technologia (Stack)
- **Framework**: Flutter
- **API**: [OpenWeatherMap API](https://openweathermap.org/api)
- **Pakiety**:
  - `http`: Komunikacja sieciowa.
  - `geolocator`: Obsługa GPS.
  - `flutter_dotenv`: Bezpieczne przechowywanie kluczy API.

---

## Notatki techniczne
- Projekt wykorzystuje `Autocomplete` dla płynnego wyszukiwania miast.
- Obsługuje automatyczne ładowanie danych dla Warszawy przy starcie aplikacji.
- Posiada zoptymalizowany mechanizm "debounce" dla zapytań API podczas wpisywania tekstu.

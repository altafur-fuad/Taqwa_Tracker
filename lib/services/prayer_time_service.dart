import 'package:flutter/foundation.dart';
import 'package:adhan_dart/adhan_dart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

/// Prayer time calculation service using adhan_dart.
/// Default: Dhaka, Bangladesh | Karachi method | Hanafi madhab.
class PrayerTimeService {
  static final PrayerTimeService instance = PrayerTimeService._();
  PrayerTimeService._();

  // Default Dhaka coordinates
  double _latitude = 23.8103;
  double _longitude = 90.4125;
  String _cityName = 'Dhaka';

  double get latitude => _latitude;
  double get longitude => _longitude;
  String get cityName => _cityName;

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _latitude = prefs.getDouble('prayer_lat') ?? 23.8103;
    _longitude = prefs.getDouble('prayer_lng') ?? 90.4125;
    _cityName = prefs.getString('prayer_city') ?? 'Dhaka';
  }

  Future<void> setLocation(double lat, double lng, String city) async {
    _latitude = lat;
    _longitude = lng;
    _cityName = city;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('prayer_lat', lat);
    await prefs.setDouble('prayer_lng', lng);
    await prefs.setString('prayer_city', city);
  }

  /// Detect location via GPS and reverse geocoding.
  /// Returns city name on success, or error message on failure.
  Future<String> detectLocation() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return 'Location services are disabled';
      }

      // Check and request permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return 'Location permission denied';
        }
      }
      if (permission == LocationPermission.deniedForever) {
        return 'Location permission permanently denied';
      }

      // Get current position
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );

      // Reverse geocode to get city name (Skip placemarkFromCoordinates on Web)
      String city = '${position.latitude.toStringAsFixed(2)}, ${position.longitude.toStringAsFixed(2)}';
      if (!kIsWeb) {
        try {
          final placemarks = await placemarkFromCoordinates(
            position.latitude,
            position.longitude,
          );
          if (placemarks.isNotEmpty) {
            final place = placemarks.first;
            city = place.locality ??
                place.subAdministrativeArea ??
                place.administrativeArea ??
                city;
          }
        } catch (_) {}
      }

      // Save location
      await setLocation(position.latitude, position.longitude, city);
      return city;
    } catch (e) {
      return 'Error detecting location: $e';
    }
  }

  /// Calculate prayer times for a given date.
  PrayerTimeResult getTimes(DateTime date) {
    final coordinates = Coordinates(_latitude, _longitude);
    final params = CalculationMethodParameters.karachi()
      ..madhab = Madhab.hanafi;

    final prayerTimes = PrayerTimes(
      coordinates: coordinates,
      date: DateTime(date.year, date.month, date.day),
      calculationParameters: params,
      precision: true,
    );

    return PrayerTimeResult(
      fajr: prayerTimes.fajr.toLocal(),
      sunrise: prayerTimes.sunrise.toLocal(),
      dhuhr: prayerTimes.dhuhr.toLocal(),
      asr: prayerTimes.asr.toLocal(),
      maghrib: prayerTimes.maghrib.toLocal(),
      isha: prayerTimes.isha.toLocal(),
    );
  }

  /// Get Seheri end time (= Fajr start)
  DateTime getSeheriEnd(DateTime date) => getTimes(date).fajr;

  /// Get Iftar time (= Maghrib)
  DateTime getIftarTime(DateTime date) => getTimes(date).maghrib;

  /// Get next prayer info
  NextPrayer getNextPrayer(DateTime now) {
    final times = getTimes(now);
    final entries = [
      MapEntry('fajr', times.fajr),
      MapEntry('sunrise', times.sunrise),
      MapEntry('dhuhr', times.dhuhr),
      MapEntry('asr', times.asr),
      MapEntry('maghrib', times.maghrib),
      MapEntry('isha', times.isha),
    ];

    for (final entry in entries) {
      if (now.isBefore(entry.value)) {
        return NextPrayer(
          name: entry.key,
          time: entry.value,
          remaining: entry.value.difference(now),
        );
      }
    }

    // All prayers passed, next is tomorrow's Fajr
    final tomorrow = now.add(const Duration(days: 1));
    final tomorrowTimes = getTimes(tomorrow);
    return NextPrayer(
      name: 'fajr',
      time: tomorrowTimes.fajr,
      remaining: tomorrowTimes.fajr.difference(now),
    );
  }

  /// Get forbidden prayer times for a given date.
  /// Three periods: after Fajr→Sunrise, Zenith (~10min before Dhuhr), after Asr→Maghrib.
  List<ForbiddenPeriod> getForbiddenTimes(DateTime date) {
    final times = getTimes(date);
    final now = DateTime.now();

    final periods = <ForbiddenPeriod>[
      ForbiddenPeriod(
        nameKey: 'forbidden_after_fajr',
        start: times.fajr,
        end: times.sunrise,
        isActive: now.isAfter(times.fajr) && now.isBefore(times.sunrise),
      ),
      ForbiddenPeriod(
        nameKey: 'forbidden_zenith',
        start: times.dhuhr.subtract(const Duration(minutes: 10)),
        end: times.dhuhr,
        isActive: now.isAfter(times.dhuhr.subtract(const Duration(minutes: 10))) &&
            now.isBefore(times.dhuhr),
      ),
      ForbiddenPeriod(
        nameKey: 'forbidden_after_asr',
        start: times.asr,
        end: times.maghrib,
        isActive: now.isAfter(times.asr) && now.isBefore(times.maghrib),
      ),
    ];

    return periods;
  }

  /// Format time as HH:mm AM/PM
  static String formatTime(DateTime time) {
    return DateFormat('hh:mm a').format(time);
  }
}

class PrayerTimeResult {
  final DateTime fajr;
  final DateTime sunrise;
  final DateTime dhuhr;
  final DateTime asr;
  final DateTime maghrib;
  final DateTime isha;

  const PrayerTimeResult({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
  });
}

class NextPrayer {
  final String name;
  final DateTime time;
  final Duration remaining;

  const NextPrayer({
    required this.name,
    required this.time,
    required this.remaining,
  });
}

/// Predefined cities for location selection (Bangladesh focus)
class PrayerCities {
  static const List<Map<String, dynamic>> cities = [
    {'name': 'Dhaka', 'nameBn': 'ঢাকা', 'lat': 23.8103, 'lng': 90.4125},
    {'name': 'Chittagong', 'nameBn': 'চট্টগ্রাম', 'lat': 22.3569, 'lng': 91.7832},
    {'name': 'Rajshahi', 'nameBn': 'রাজশাহী', 'lat': 24.3636, 'lng': 88.6241},
    {'name': 'Khulna', 'nameBn': 'খুলনা', 'lat': 22.8456, 'lng': 89.5403},
    {'name': 'Sylhet', 'nameBn': 'সিলেট', 'lat': 24.8949, 'lng': 91.8687},
    {'name': 'Comilla', 'nameBn': 'কুমিল্লা', 'lat': 23.4607, 'lng': 91.1809},
    {'name': 'Barishal', 'nameBn': 'বরিশাল', 'lat': 22.7010, 'lng': 90.3535},
    {'name': 'Rangpur', 'nameBn': 'রংপুর', 'lat': 25.7439, 'lng': 89.2752},
    {'name': 'Mymensingh', 'nameBn': 'ময়মনসিংহ', 'lat': 24.7471, 'lng': 90.4203},
    {'name': 'Makkah', 'nameBn': 'মক্কা', 'lat': 21.3891, 'lng': 39.8579},
    {'name': 'Madinah', 'nameBn': 'মদিনা', 'lat': 24.4539, 'lng': 39.6142},
  ];
}

/// Represents a forbidden prayer time period
class ForbiddenPeriod {
  final String nameKey;
  final DateTime start;
  final DateTime end;
  final bool isActive;

  const ForbiddenPeriod({
    required this.nameKey,
    required this.start,
    required this.end,
    required this.isActive,
  });
}


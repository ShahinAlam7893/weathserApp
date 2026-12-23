import 'package:geolocator/geolocator.dart';

class LocationService {

  Future<Position> getCurrentPosition() async {

    bool hasPermission =
        await Geolocator.isLocationServiceEnabled();

    if (!hasPermission) {
      throw Exception('Location service is disabled');
    }
    LocationPermission permission =
        await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        throw Exception('Location permission denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Location permission permanently denied. Please enable it from settings.',
      );
    }

    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );

    return position;
  }
}
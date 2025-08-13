import 'package:geolocator/geolocator.dart';

class LocationService {
  static double longitude = 0.0;
  static double latitude = 0.0 ;

   static Future<void> getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      latitude = position.latitude;
      longitude = position.longitude;
    } catch (e) {
      print('Error getting location: $e');
    }
  }
}
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart'; // Naya package import kiya
import 'package:flutter/foundation.dart';

class LocationService {
  
  // 1. Coordinates fetch karne wala function (Jo pehle banaya tha)
  Future<Position> getCurrentLiveLocation() async {
    if (kIsWeb) {
      return Position(
        latitude: 21.1702, longitude: 72.8311, // Default fallback coordinates
        timestamp: DateTime.now(), accuracy: 1.0, altitude: 0.0,
        heading: 0.0, speed: 0.0, speedAccuracy: 0.0, altitudeAccuracy: 0.0, headingAccuracy: 0.0,
      );
    }

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return Future.error('Location services are disabled.');

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return Future.error('Location permissions are denied.');
    }
    
    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied.');
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
      timeLimit: const Duration(seconds: 5),
    );
  }

  // 2. NEW FUNCTION: Coordinates se Exact Location Name (Address) nikalna
  Future<String> getExactAddressFromCoords(Position position) async {
    try {
      // Coordinates ko pass karke placemarks ki list nikalenge
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude, 
        position.longitude
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        
        // Aap yahan se Locality, SubLocality, ya AdministrativeArea nikal sakte hain
        // place.locality = City (e.g., Surat)
        // place.subLocality = Area (e.g., Adajan)
        String areaName = place.subLocality ?? place.locality ?? "Unknown Area";
        String cityName = place.locality ?? "";
        
        return "$areaName, $cityName"; // Result format: "Adajan, Surat"
      }
      return "Location Name Not Found";
    } catch (e) {
      return "Lat: ${position.latitude.toStringAsFixed(2)}, Lon: ${position.longitude.toStringAsFixed(2)}";
    }
  }
}
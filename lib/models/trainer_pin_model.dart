import 'package:google_maps_flutter/google_maps_flutter.dart';

class TrainerPinModel {
  final String id;
  final String name;
  final String avatarUrl;
  final List<String> specialties;
  final bool isAvailable;
  final double distanceKm;
  final String locationArea;
  final List<String> openTo;
  final String quote;
  final LatLng latLng;

  const TrainerPinModel({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.specialties,
    required this.isAvailable,
    required this.distanceKm,
    required this.locationArea,
    required this.openTo,
    required this.quote,
    required this.latLng,
  });
}

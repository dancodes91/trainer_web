import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class StudioPinModel {
  final String id;
  final String studioName;
  final String location;
  final List<String> modalities;
  final bool isHiring;
  final LatLng latLng;
  final Color markerColor;
  final Color silhouetteColor;

  const StudioPinModel({
    required this.id,
    required this.studioName,
    required this.location,
    required this.modalities,
    required this.isHiring,
    required this.latLng,
    required this.markerColor,
    required this.silhouetteColor,
  });
}

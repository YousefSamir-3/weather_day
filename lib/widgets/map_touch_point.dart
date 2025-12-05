import 'package:flutter/material.dart';

class MapTouchPoint extends StatelessWidget {
  final double lat;
  final double lon;

  const MapTouchPoint({super.key, required this.lat, required this.lon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(Icons.location_on, color: Colors.red, size: 30),
        Text('Lat: $lat, Lon: $lon'),
      ],
    );
  }
}

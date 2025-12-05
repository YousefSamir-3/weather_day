// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// class WeatherMap extends StatelessWidget {
//   const WeatherMap({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final initialPosition = const LatLng(51.5074, -0.1278); // London مثال
//     return Scaffold(
//       appBar: AppBar(title: const Text('Weather Map')),
//       body: GoogleMap(
//         initialCameraPosition: CameraPosition(
//           target: initialPosition,
//           zoom: 10,
//         ),
//         markers: {
//           Marker(
//             markerId: const MarkerId('current'),
//             position: initialPosition,
//           ),
//         },
//       ),
//     );
//   }
// }

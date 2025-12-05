// import 'package:flutter/material.dart';
// import '../models/weather_model.dart';

// class ForecastList extends StatelessWidget {
//   final List<WeatherForecast> forecast;

//   const ForecastList({super.key, required this.forecast});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: forecast.map((f) {
//         return Container(
//           margin: const EdgeInsets.symmetric(vertical: 6),
//           padding: const EdgeInsets.all(15),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(15),
//             boxShadow: [
//               BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8),
//             ],
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(f.day, style: const TextStyle(fontSize: 18)),
//               Text(
//                 "${f.dayTemp.toStringAsFixed(1)}°C",
//                 style: const TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//         );
//       }).toList(),
//     );
//   }
// }

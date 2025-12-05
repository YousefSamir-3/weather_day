// widgets/temp_card.dart
import 'package:flutter/material.dart';

class TempCard extends StatelessWidget {
  final double currentTemp;
  final double maxTemp;
  final double minTemp;

  const TempCard({
    super.key,
    required this.currentTemp,
    required this.maxTemp,
    required this.minTemp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          Text(
            "${currentTemp.toStringAsFixed(1)}°C",
            style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            "الحد الأقصى: ${maxTemp.toStringAsFixed(1)}°  •  الحد الأدنى: ${minTemp.toStringAsFixed(1)}°",
            style: TextStyle(fontSize: 16, color: Colors.grey[700]),
          ),
        ],
      ),
    );
  }
}

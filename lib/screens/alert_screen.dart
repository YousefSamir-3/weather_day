import 'package:flutter/material.dart';
import '../models/alert_model.dart';

class AlertScreen extends StatelessWidget {
  final List<WeatherAlert> alerts;

  const AlertScreen({super.key, required this.alerts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather Alerts')),
      body: ListView.builder(
        itemCount: alerts.length,
        itemBuilder: (context, index) {
          final alert = alerts[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(alert.title),
              subtitle: Text(alert.description),
            ),
          );
        },
      ),
    );
  }
}

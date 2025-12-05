//splash_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/weather_cubit.dart';
import '../cubits/weather_states.dart';
import 'weather_home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  void _loadWeather() async {
    final cubit = context.read<WeatherCubit>();
    await cubit.loadWeatherFromLocation();

    // بعد ما البيانات تجي، نروح على الويزر هوم
    final state = cubit.state;
    if (state is WeatherLoaded) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const WeatherHome()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.blueAccent,
        child: const Center(
          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 4),
        ),
      ),
    );
  }
}

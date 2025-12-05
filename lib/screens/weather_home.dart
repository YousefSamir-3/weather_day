// weather_home.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/weather_cubit.dart';
import '../cubits/weather_states.dart';
import '../models/weather_model.dart';
import '../services/tts_service.dart';
import '../services/vibration_service.dart';

class WeatherHome extends StatefulWidget {
  const WeatherHome({super.key});

  @override
  State<WeatherHome> createState() => _WeatherHomeState();
}

class _WeatherHomeState extends State<WeatherHome> {
  final tts = TtsService.instance;
  final vibration = VibrationService();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WeatherCubit, WeatherState>(
      listener: (context, state) {
        if (state is WeatherLoaded) {
          _speakAndVibrate(state.weather);
        }
      },
      builder: (context, state) {
        if (state is WeatherLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is WeatherLoaded) {
          final w = state.weather;
          final condAr = _arabicCondition(w.condition);

          return Scaffold(
            extendBodyBehindAppBar: true,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              centerTitle: true,
              title: Text(
                w.city, // الاسم هنا من API مباشرة
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            body: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(gradient: _gradient(w.condition)),
              child: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Column(
                        children: [
                          Image.asset(
                            _getLocalIcon(w.condition),
                            width: 120,
                            height: 120,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            condAr,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 25),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(.2),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "${w.currentTemp.toStringAsFixed(1)}°",
                              style: const TextStyle(
                                fontSize: 70,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "الأقصى: ${w.maxTemp}°   |   الأدنى: ${w.minTemp}°",
                              style: const TextStyle(
                                fontSize: 18,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _info("الرياح", "${w.wind} كم/س"),
                          _info("الرطوبة", "${w.humidity}%"),
                          _info("جودة الهواء", "${w.aqi}"),
                        ],
                      ),
                      const SizedBox(height: 40),
                      ElevatedButton(
                        onPressed: () =>
                            _speakAndVibrate(w), // إعادة الفويس أوفر
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                            horizontal: 35,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text(
                          "سماع تفاصيل الطقس",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        return const Scaffold(body: Center(child: Text("ابحث عن مدينة")));
      },
    );
  }

  void _speakAndVibrate(WeatherModel w) {
    final ar = _arabicCondition(w.condition);
    final tip = _tip(w);

    vibration.vibrateWeather(w.condition);

    tts.speakWeather(
      key: w.city,
      city: w.city,
      conditionArabic: ar,
      currentTemp: w.currentTemp,
      maxTemp: w.maxTemp,
      minTemp: w.minTemp,
      windKph: w.wind,
      humidity: w.humidity.toDouble(),
      aqi: w.aqi,
      tip: tip,
    );
  }

  String _arabicCondition(String c) {
    c = c.toLowerCase();
    if (c.contains("sun") || c.contains("clear")) return "مشمس";
    if (c.contains("cloud")) return "غائم";
    if (c.contains("rain")) return "ممطر";
    if (c.contains("storm")) return "عاصف";
    if (c.contains("snow")) return "ثلوج";
    return c;
  }

  String _tip(WeatherModel w) {
    final c = w.condition.toLowerCase();
    if (c.contains("sun")) return "ارتدِ نظارة شمس واشرب ماء كفاية.";
    if (c.contains("rain")) return "لا تنسَ المظلة.";
    if (c.contains("cloud")) return "الجو لطيف اليوم.";
    if (c.contains("storm")) return "الأفضل عدم الخروج الآن.";
    if (c.contains("snow")) return "ارتدِ ملابس ثقيلة.";
    return "يوم جميل!";
  }

  LinearGradient _gradient(String condition) {
    condition = condition.toLowerCase();
    if (condition.contains("sun") || condition.contains("clear")) {
      return const LinearGradient(
        colors: [Color(0xffFDBB2D), Color(0xff22C1C3)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    }
    if (condition.contains("cloud")) {
      return const LinearGradient(
        colors: [Color(0xff757F9A), Color(0xffD7DDE8)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    }
    if (condition.contains("rain")) {
      return const LinearGradient(
        colors: [Color(0xff4CA1AF), Color(0xff2C3E50)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    }
    if (condition.contains("storm")) {
      return const LinearGradient(
        colors: [Color(0xff373B44), Color(0xff4286f4)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    }
    if (condition.contains("snow")) {
      return const LinearGradient(
        colors: [Color(0xffE0EAFC), Color(0xffCFDEF3)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    }
    return const LinearGradient(
      colors: [Color(0xff8e9eab), Color(0xffeef2f3)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
  }

  Widget _info(String title, String value) {
    return Container(
      width: 110,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.3),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  String _getLocalIcon(String condition) {
    condition = condition.toLowerCase();
    if (condition.contains("sun") || condition.contains("clear"))
      return "assets/images/Weather_icons/clear.png";
    if (condition.contains("cloud"))
      return "assets/images/Weather_icons/cloudy.png";
    if (condition.contains("mist"))
      return "assets/images/Weather_icons/mist.png";
    if (condition.contains("rain"))
      return "assets/images/Weather_icons/rainy.png";
    if (condition.contains("snow"))
      return "assets/images/Weather_icons/snow.png";
    if (condition.contains("storm"))
      return "assets/images/Weather_icons/thunderstorm.png";
    return "assets/images/Weather_icons/clear.png";
  }
}

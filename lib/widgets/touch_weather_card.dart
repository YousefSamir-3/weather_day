import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:weather_day/models/weather_model.dart';
import 'package:weather_day/services/weather_translator.dart';

class TouchWeatherCard extends StatelessWidget {
  final WeatherModel weather;
  TouchWeatherCard({required this.weather});

  final FlutterTts tts = FlutterTts();

  Future<void> _speakDetails() async {
    await tts.setLanguage("ar-EG");
    await tts.setPitch(1);
    await tts.setSpeechRate(0.45);

    String text =
        "الجو الآن في ${WeatherTranslator.translateCity(weather.city)} "
        "${WeatherTranslator.translateCondition(weather.condition)}. "
        "درجة الحرارة ${weather.currentTemp} درجة. "
        "الحرارة العظمى ${weather.maxTemp} والصغرى ${weather.minTemp}. "
        "سرعة الرياح ${weather.wind} كيلو متر في الساعة. "
        "الرطوبة ${weather.humidity} في المية. "
        "نصيحة اليوم: ${WeatherTranslator.getAdvice(weather.condition)}";

    await tts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _speakDetails,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.black12,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Text(
            "اضغط هنا لسماع حالة الطقس",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

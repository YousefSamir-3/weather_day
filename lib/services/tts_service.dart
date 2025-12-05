//tts_service
import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  TtsService._private();
  static final TtsService instance = TtsService._private();

  final FlutterTts _tts = FlutterTts();
  String _lastSpokenKey = '';
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;

    await _tts.setLanguage('ar-EG');
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
  }

  Future<void> speakWeather({
    required String key,
    String? city,
    String? conditionArabic,
    double? currentTemp,
    double? maxTemp,
    double? minTemp,
    double? windKph,
    double? humidity,
    int? aqi,
    String? tip,
  }) async {
    await init();

    if (_lastSpokenKey == key) return;
    _lastSpokenKey = key;

    final buffer = StringBuffer();

    if ((city == null || city.isEmpty)) {
      if (tip != null && tip.isNotEmpty) buffer.write(tip);
    } else {
      buffer.write("المدينة $city. ");
      buffer.write("الطقس الآن: $conditionArabic. ");
      buffer.write("درجة الحرارة الحالية ${currentTemp?.toStringAsFixed(1)}. ");
      buffer.write("الحد الأقصى ${maxTemp?.toStringAsFixed(1)}. ");
      buffer.write("الحد الأدنى ${minTemp?.toStringAsFixed(1)}. ");
      buffer.write("الرياح ${windKph?.toStringAsFixed(1)}. ");
      buffer.write("الرطوبة ${humidity?.toStringAsFixed(0)} بالمئة. ");
      buffer.write("جودة الهواء $aqi. ");
      if (tip != null) buffer.write("نصيحة: $tip.");
    }

    await _tts.stop();
    await _tts.speak(buffer.toString());
  }

  Future<void> stop() async => _tts.stop();
  void reset() => _lastSpokenKey = '';
}

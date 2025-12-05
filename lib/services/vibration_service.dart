//vibration_service.dart
import 'package:vibration/vibration.dart';

class VibrationService {
  /// اهتزاز بناءً على حالة الطقس
  Future<void> vibrateWeather(String condition) async {
    try {
      if (!(await Vibration.hasVibrator() ?? false)) return;

      final c = condition.toLowerCase();
      int duration = 150; // مدة افتراضية
      List<int>? pattern;

      if (c.contains('sun') ||
          c.contains('clear') ||
          c.contains('صافي') ||
          c.contains('مشمس')) {
        duration = 80;
      } else if (c.contains('rain') ||
          c.contains('shower') ||
          c.contains('مطر')) {
        duration = 200;
      } else if (c.contains('cloud') ||
          c.contains('cloudy') ||
          c.contains('غيوم')) {
        duration = 120;
      } else if (c.contains('fog') ||
          c.contains('mist') ||
          c.contains('ضباب')) {
        pattern = [0, 60, 40, 60]; // بعض الأجهزة تدعم pattern
      }

      if (pattern != null) {
        if (await Vibration.hasAmplitudeControl() ?? false) {
          Vibration.vibrate(
            pattern: pattern,
            intensities: [128, 255, 128, 255],
          );
        } else {
          Vibration.vibrate(pattern: pattern);
        }
      } else {
        Vibration.vibrate(duration: duration);
      }
    } catch (e) {
      print("Vibration error: $e");
    }
  }

  /// اهتزاز عند وجود خطأ
  Future<void> error() async {
    if (!(await Vibration.hasVibrator() ?? false)) return;
    Vibration.vibrate(duration: 300);
  }
}

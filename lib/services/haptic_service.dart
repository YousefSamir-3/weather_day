import 'package:vibration/vibration.dart';

class HapticService {
  static Future<void> vibrate({int duration = 200}) async {
    final hasVibrator = await Vibration.hasVibrator();
    if (hasVibrator == true) {
      await Vibration.vibrate(duration: duration);
    }
  }
}

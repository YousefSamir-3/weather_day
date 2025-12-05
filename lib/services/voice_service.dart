import 'dart:async';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';

class VoiceService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _available = false;

  /// تهيئة الـ Speech و catching الأخطاء
  Future<bool> init() async {
    try {
      _available = await _speech.initialize(
        onError: (e) => print("STT Error: $e"),
        onStatus: (s) => print("STT Status: $s"),
      );
    } catch (e) {
      print("STT not available: $e");
      _available = false;
    }
    return _available;
  }

  /// تحقق من إذن الميكروفون
  Future<bool> checkPermission() async {
    var status = await Permission.microphone.status;
    if (!status.isGranted) {
      status = await Permission.microphone.request();
    }
    return status.isGranted;
  }

  /// الاستماع مرة واحدة وإرجاع النص
  Future<String?> listenOnce() async {
    if (!await checkPermission()) return null;

    final ok = await init();
    if (!ok) return null;

    final completer = Completer<String?>();
    String recognized = "";

    _speech.listen(
      // حاول اكتب "ar" لو "ar_EG" مش شغال على جهازك
      localeId: "ar",
      listenFor: const Duration(seconds: 4),
      pauseFor: const Duration(seconds: 1),
      onResult: (result) {
        recognized = result.recognizedWords;
        if (result.finalResult && !completer.isCompleted) {
          completer.complete(recognized);
          _speech.stop();
        }
      },
    );

    return completer.future.then((value) {
      if (value == null || value.trim().isEmpty) return null;
      return value;
    });
  }

  void stop() {
    try {
      _speech.stop();
    } catch (_) {}
  }
}

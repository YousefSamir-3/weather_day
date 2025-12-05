part of 'accessibility_cubit.dart';

abstract class AccessibilityState {
  final bool voiceEnabled;
  final bool hapticEnabled;

  AccessibilityState({this.voiceEnabled = true, this.hapticEnabled = true});
}

class AccessibilityInitial extends AccessibilityState {}

class VoiceEnabled extends AccessibilityState {
  VoiceEnabled(bool enabled) : super(voiceEnabled: enabled);
}

class HapticEnabled extends AccessibilityState {
  HapticEnabled(bool enabled) : super(hapticEnabled: enabled);
}

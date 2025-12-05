import 'package:flutter_bloc/flutter_bloc.dart';

class AccessibilityState {
  final bool ttsEnabled;
  final bool vibrationEnabled;

  AccessibilityState({this.ttsEnabled = true, this.vibrationEnabled = true});

  AccessibilityState copyWith({bool? ttsEnabled, bool? vibrationEnabled}) {
    return AccessibilityState(
      ttsEnabled: ttsEnabled ?? this.ttsEnabled,
      vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
    );
  }
}

class AccessibilityCubit extends Cubit<AccessibilityState> {
  AccessibilityCubit() : super(AccessibilityState());

  void toggleTts(bool value) => emit(state.copyWith(ttsEnabled: value));
  void toggleVibration(bool value) =>
      emit(state.copyWith(vibrationEnabled: value));
}

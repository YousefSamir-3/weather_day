import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsState {
  final bool useMetric;
  final bool notificationsEnabled;

  SettingsState({this.useMetric = true, this.notificationsEnabled = true});

  SettingsState copyWith({bool? useMetric, bool? notificationsEnabled}) {
    return SettingsState(
      useMetric: useMetric ?? this.useMetric,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(SettingsState());

  void toggleMetric(bool value) => emit(state.copyWith(useMetric: value));
  void toggleNotifications(bool value) =>
      emit(state.copyWith(notificationsEnabled: value));
}

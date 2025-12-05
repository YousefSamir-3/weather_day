import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/weather_service.dart';
import '../services/location_service.dart';
import 'weather_states.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final WeatherService weatherService;
  final LocationService locationService;

  WeatherCubit(this.weatherService, this.locationService)
    : super(WeatherInitial());

  Future<void> loadWeatherFromLocation() async {
    try {
      emit(WeatherLoading());

      // نجيب الـ Position مباشرة
      final pos = await locationService.getCurrentLocation();

      // نجيب الطقس بالإحداثيات
      final weather = await weatherService.fetchWeatherByLocation(
        pos.latitude,
        pos.longitude,
      );

      emit(WeatherLoaded(weather));
    } catch (e) {
      emit(WeatherError(e.toString()));
    }
  }
}

import 'package:weather_day/models/weather_model.dart';

abstract class WeatherState {}

class WeatherInitial extends WeatherState {}

class WeatherLoading extends WeatherState {}

class WeatherLoaded extends WeatherState {
  final WeatherModel weather;
  WeatherLoaded({required this.weather});
}

class WeatherError extends WeatherState {
  final String message;
  final WeatherErrorType type;

  WeatherError({required this.message, required this.type});
}

enum WeatherErrorType { noInternet, cityNotFound, serverError, unknown }

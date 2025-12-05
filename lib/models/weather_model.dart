//weather_model.dart
class WeatherModel {
  final String city;
  final String condition;
  final double currentTemp;
  final double maxTemp;
  final double minTemp;
  final double wind;
  final int humidity;
  final int aqi;

  WeatherModel({
    required this.city,
    required this.condition,
    required this.currentTemp,
    required this.maxTemp,
    required this.minTemp,
    required this.wind,
    required this.humidity,
    this.aqi = 50,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      city: json['location']['name'],
      condition: json['current']['condition']['text'],
      currentTemp: (json['current']['temp_c'] as num).toDouble(),
      maxTemp: (json['forecast']['forecastday'][0]['day']['maxtemp_c'] as num)
          .toDouble(),
      minTemp: (json['forecast']['forecastday'][0]['day']['mintemp_c'] as num)
          .toDouble(),
      wind: (json['current']['wind_kph'] as num).toDouble(),
      humidity: json['current']['humidity'],
      aqi: json['current']['air_quality'] != null
          ? (json['current']['air_quality']['us-epa-index'] as num).toInt()
          : 50,
    );
  }
}

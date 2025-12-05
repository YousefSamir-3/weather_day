import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  final String apiKey = "6e66fe94a6494f2ea47153013252911";
  final String baseUrl = "https://api.weatherapi.com/v1/forecast.json";

  Future<WeatherModel> fetchWeatherByLocation(double lat, double lon) async {
    final url = Uri.parse('$baseUrl?key=$apiKey&q=$lat,$lon&days=1&aqi=yes');

    final response = await http.get(url).timeout(const Duration(seconds: 8));

    if (response.statusCode != 200) {
      throw Exception("HTTP ${response.statusCode}");
    }

    final data = json.decode(response.body);

    if (data["error"] != null) {
      throw Exception(data["error"]["message"] ?? "خطأ غير معروف");
    }

    return WeatherModel.fromJson(data);
  }
}

class WeatherAlert {
  final String title;
  final String description;

  WeatherAlert({required this.title, required this.description});

  factory WeatherAlert.fromJson(Map<String, dynamic> json) {
    return WeatherAlert(
      title: json['headline'] ?? 'No Title',
      description: json['msg'] ?? 'No Description',
    );
  }
}

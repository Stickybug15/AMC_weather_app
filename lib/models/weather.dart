class Weather {
  //This is the properties(field) it hold our weather data
  final String city;
  final String mainCondition;
  final double temperature;
  final String description;
  final int humidity;
  final double windspeed;

//Constructor: This will initialize fields
  Weather({
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windspeed,
    required this.mainCondition,
  });


  factory Weather.fromJson(Map<String, dynamic> json){
    return Weather(city: json['name'] ?? '',
        temperature: (json['main']['temp'] ?? 0).toDouble(),
        description: json['weather'][0]['main'] ?? '',
        humidity: json['main']['humidity'] ?? 0,
        windspeed: (json['wind']['speed'] ?? 0).toDouble(),
        mainCondition: '',
    );
  }



}
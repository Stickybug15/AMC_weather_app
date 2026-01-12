import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';


class WeatherService {
  //Static Constant
  static const String apiKey = '9ffeef7c8dd5217ca09ea62aa597bba7';
  static const String baseUrl = 'https:api.openweathermap.org/data/2.5/weather';


  static Future<Weather> getWeather(String cityName) async{

    try {
      String url = '$baseUrl?q=$cityName&appid=$apiKey&unit=metric';
      if (kIsWeb){
        url = 'https://corsproxy.io/?${Uri.encodeComponent(url)}';
      }
      final http.Response response = await http.get(Uri.parse(url),
        headers:{'Content-Type': 'application/json'},
      );
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
        }
      else if (response.statusCode == 404){
        throw Exception('City not found, Please check the spelling');
      }
      else{
        throw Exception("failed to load weather. Status: ${response.statusCode} ${response.body}");
      }
    }
    catch(e){
      throw Exception('Failed to load weather: $e');
    }
  }
}



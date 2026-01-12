import 'package:flutter/material.dart';
import 'screens/weather_screen.dart'; // Import the screen file you provided

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // This hides the "Debug" banner in the top right corner
      debugShowCheckedModeBanner: false,

      title: '🌤️ Weather App',

      // Setting up a global theme that matches your blue UI in weather_screen.dart
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.blue,
        // Optional: Ensure the background color matches the app style
        scaffoldBackgroundColor: Colors.white,
      ),

      // APPLICATION STARTING POINT:
      // This tells Flutter to open WeatherScreen when the app starts.
      home: const WeatherScreen(),
    );
  }
}

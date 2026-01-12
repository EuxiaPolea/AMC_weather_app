// lib/main.dart

import 'package:flutter/material.dart';
import 'screens/weather_screen.dart'; // Import the new screen file

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      // Set the WeatherScreen as the home screen
      home: const WeatherScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/splash_screen.dart';
import 'screens/home_screen.dart';


void main() {
  runApp(const RecueilApp());
}

class RecueilApp extends StatelessWidget {
  const RecueilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recueil de chants',
      debugShowCheckedModeBanner: false,

      // 🌞 Thème clair
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
      ),

      // 🌙 Thème sombre
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
      ),

      // 🎯 SUIT LE SYSTÈME DU TÉLÉPHONE
      themeMode: ThemeMode.system,

      home: const SplashScreen(),
    );
  }
}

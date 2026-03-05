import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const HealthBridgeApp());
}

class HealthBridgeApp extends StatelessWidget {
  const HealthBridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HealthBridge',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2AACBB),
        fontFamily: 'Poppins', // Tambahkan font Poppins di pubspec.yaml
        scaffoldBackgroundColor: const Color(0xFFFFFFFF),
      ),
      home: const SplashScreen(),
    );
  }
}
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const BreadShopApp());
}

class BreadShopApp extends StatelessWidget {
  const BreadShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'La Maison Bakery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB5813C),
          primary: const Color(0xFFB5813C),
          secondary: const Color(0xFFE8C98A),
          surface: const Color(0xFFFFF8F0),
        ),
        useMaterial3: true,
        fontFamily: 'Georgia',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6B3A1F),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFB5813C)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFB5813C), width: 2),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
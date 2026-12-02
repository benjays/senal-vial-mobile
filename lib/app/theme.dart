import 'package:flutter/material.dart';

/// Identidad Señal Vial: amarillo de señal, asfalto y naranja de seguridad.
class Marca {
  static const asfalto = Color(0xFF1F2933);
  static const amarillo = Color(0xFFFFC400);
  static const naranja = Color(0xFFF26B21);
  static const blanco = Color(0xFFFFFFFF);
  static const fondo = Color(0xFFF5F6F8);

  static ThemeData tema() {
    final scheme = ColorScheme.fromSeed(
      seedColor: amarillo,
      primary: asfalto,
      onPrimary: blanco,
      secondary: amarillo,
      onSecondary: asfalto,
      tertiary: naranja,
      surface: blanco,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: fondo,
      appBarTheme: const AppBarTheme(
        backgroundColor: asfalto,
        foregroundColor: blanco,
        centerTitle: false,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: amarillo,
          foregroundColor: asfalto,
          minimumSize: const Size.fromHeight(52), // área táctil >= 48dp
          textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: asfalto,
          minimumSize: const Size.fromHeight(52),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
        filled: true,
        fillColor: blanco,
      ),
    );
  }
}

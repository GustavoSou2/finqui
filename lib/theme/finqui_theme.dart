import 'package:flutter/material.dart';

final ThemeData finquiTheme = ThemeData(
  useMaterial3: true,
  primaryColor: const Color(0xFF1F6FEB), // Azul → confiança e tecnologia
  scaffoldBackgroundColor: const Color(0xFFF5F6FA), // Cinza claro → fundo clean
  colorScheme: const ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF1F6FEB), // Azul → fluxo neutro
    onPrimary: Colors.white,
    secondary: Color(0xFF2ECC71), // Verde → sucesso, contas pagas
    onSecondary: Colors.white,
    error: Color(0xFFE74C3C), // Vermelho → vencido
    onError: Colors.white,
    background: Color(0xFFEFEFEF), // Cinza claro → fundo
    onBackground: Color(0xFFEFEFEF), // Cinza escuro → textos
    surface: Colors.white,
    onSurface: Color(0xFF2C3E50),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1F6FEB),
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Color(0xFF2C3E50)),
    bodyMedium: TextStyle(color: Color(0xFF2C3E50)),
    bodySmall: TextStyle(color: Color(0xFF2C3E50)),
  ),
);

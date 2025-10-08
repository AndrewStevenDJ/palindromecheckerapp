import 'package:flutter/material.dart';

class AppTheme {
  // Constructor privado para evitar que se instancie la clase.
  AppTheme._();

  static final ThemeData lightTheme = ThemeData(
    // 1. Habilitar Material Design 3
    useMaterial3: true,
    
    // 2. Definir el esquema de colores basado en tu color primario
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFFEEB011),
    ),
    
    // Opcional: Puedes aplicar estilos de texto globales aquí.
    // Por ejemplo, para unificar el estilo de todo el cuerpo de la app.
    // textTheme: const TextTheme(
    //   bodyMedium: TextStyle(fontSize: 16.0, color: Colors.black87),
    // ),

    // También puedes personalizar temas para widgets específicos.
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFEEB011),
      foregroundColor: Colors.white, // Color del título y los iconos
      elevation: 2,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  );
}

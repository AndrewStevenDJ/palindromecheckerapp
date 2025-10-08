import 'package:flutter/material.dart';
import 'core/themes/app_theme.dart'; // Importamos nuestro tema
import 'features/palindrome_checker/presentation/pages/palindrome_checker_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Ocultar el banner de debug
      debugShowCheckedModeBanner: false,
      title: 'Palindrome Checker',
      // Aplicar el tema definido
      theme: AppTheme.lightTheme,
      home: const PalindromeCheckerPage(),
    );
  }
}
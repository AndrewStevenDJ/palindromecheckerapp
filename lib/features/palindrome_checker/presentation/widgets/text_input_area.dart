import 'package:flutter/material.dart';
import 'package:palindrome_checker_app/core/core.dart'; // Importamos los estilos

class TextInputArea extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onVerifyPressed;

  const TextInputArea({
    super.key,
    required this.controller,
    required this.onVerifyPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Ingresa una palabra o frase',
              labelStyle: inputLabelStyle, // Usando el estilo del core
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16.0),
          ElevatedButton(
            onPressed: onVerifyPressed,
            child: const Text('Verificar'),
          ),
        ],
      ),
    );
  }
}

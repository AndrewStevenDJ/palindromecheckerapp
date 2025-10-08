import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palindrome_checker_app/core/core.dart';
import '../bloc/palindrome_cubit.dart';
import '../bloc/palindrome_state.dart';
import '../widgets/text_input_area.dart';

class PalindromeCheckerPage extends StatelessWidget {
  const PalindromeCheckerPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Usamos BlocProvider para crear e inyectar el PalindromeCubit
    //    en el árbol de widgets. Ahora, cualquier widget hijo puede acceder a él.
    return BlocProvider(
      create: (_) => PalindromeCubit(),
      child: const _PalindromeCheckerView(),
    );
  }
}

// Separamos la vista en un widget interno para tener un `context`
// que esté por debajo del `BlocProvider`.
class _PalindromeCheckerView extends StatefulWidget {
  const _PalindromeCheckerView();

  @override
  State<_PalindromeCheckerView> createState() => _PalindromeCheckerViewState();
}

class _PalindromeCheckerViewState extends State<_PalindromeCheckerView> {
  // El TextEditingController se maneja en un StatefulWidget para gestionar
  // su ciclo de vida correctamente (crearlo en initState y limpiarlo en dispose).
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Palindrome Checker'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 2. Instancia de nuestro widget de entrada modular.
              TextInputArea(
                controller: _controller,
                onVerifyPressed: () {
                  // Ocultamos el teclado para una mejor UX.
                  FocusScope.of(context).unfocus();
                  // Accedemos al Cubit y llamamos a la función de verificación.
                  context.read<PalindromeCubit>().checkPalindrome(_controller.text);
                },
              ),
              const SizedBox(height: 32.0),

              // 3. BlocBuilder reconstruye esta parte de la UI en respuesta
              //    a nuevos estados del PalindromeCubit.
              BlocBuilder<PalindromeCubit, PalindromeState>(
                builder: (context, state) {
                  // Si isPalindrome es nulo, es el estado inicial.
                  if (state.isPalindrome == null) {
                    return const Text('Ingresa una palabra para comenzar.');
                  }
                  // Si es true, mostramos el mensaje de éxito.
                  if (state.isPalindrome!) {
                    return const Text(
                      '¡Es un palíndromo!',
                      style: resultTextStyleSuccess, // Estilo del core
                    );
                  } else {
                    // Si es false, mostramos el mensaje de error.
                    return const Text(
                      'No es un palíndromo.',
                      style: resultTextStyleError, // Estilo del core
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
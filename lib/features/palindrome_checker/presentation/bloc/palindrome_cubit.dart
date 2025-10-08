import 'package:flutter_bloc/flutter_bloc.dart';
import 'palindrome_state.dart';

class PalindromeCubit extends Cubit<PalindromeState> {
  // Definir el estado inicial usando el factory que creamos.
  PalindromeCubit() : super(PalindromeState.initial());

  
  /// Verifica si una palabra o frase es un palíndromo.
  void checkPalindrome(String word) {
    // 1. Limpiar la cadena: usa una expresión regular para remover todo lo que
    //    no sea una letra o número, y convierte todo a minúsculas.
    final cleanedWord = word.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '').toLowerCase();

    // Si después de limpiar no queda nada, reiniciamos el estado.
    if (cleanedWord.isEmpty) {
      emit(state.copyWith(inputWord: word, isPalindrome: null));
      return;
    }

    // 2. Invertir la cadena limpia de forma eficiente.
    final reversedWord = cleanedWord.split('').reversed.join('');

    // 3. Comparar la cadena limpia con su versión invertida.
    final bool isPalindromeResult = cleanedWord == reversedWord;

    // 4. Emitir un nuevo estado inmutable con los resultados.
    //    Usamos copyWith para mantener la inmutabilidad.
    emit(state.copyWith(
      inputWord: word,
      isPalindrome: isPalindromeResult,
    ));
  }
}

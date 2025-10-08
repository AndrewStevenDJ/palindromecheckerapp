import 'package:equatable/equatable.dart';

class PalindromeState extends Equatable {
  final String inputWord;
  final bool? isPalindrome;

  const PalindromeState({
    required this.inputWord,
    this.isPalindrome,
  });

  // Estado inicial de fábrica
  factory PalindromeState.initial() {
    return const PalindromeState(inputWord: '', isPalindrome: null);
  }

  // copyWith para crear un nuevo estado basado en el actual
  PalindromeState copyWith({
    String? inputWord,
    bool? isPalindrome,
  }) {
    return PalindromeState(
      inputWord: inputWord ?? this.inputWord,
      isPalindrome: isPalindrome, // Permitir que sea nulo para reiniciar
    );
  }

  @override
  List<Object?> get props => [inputWord, isPalindrome];
}

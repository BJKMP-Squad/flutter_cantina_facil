import 'package:flutter/material.dart';

/// Só o que o ColorScheme do MaterialTheme não cobre: o verde do status "Ativo".
/// Todo o resto da tela usa Theme.of(context).colorScheme.
class AppColors {
  AppColors._();

  static const Color _ativoFundoClaro = Color(0xFFE3F3E6);
  static const Color _ativoTextoClaro = Color(0xFF2E7D32);
  static const Color _ativoFundoEscuro = Color(0xFF1B3A1F);
  static const Color _ativoTextoEscuro = Color(0xFF81C784);

  static Color ativoFundo(Brightness brightness) =>
      brightness == Brightness.dark ? _ativoFundoEscuro : _ativoFundoClaro;

  static Color ativoTexto(Brightness brightness) =>
      brightness == Brightness.dark ? _ativoTextoEscuro : _ativoTextoClaro;
}


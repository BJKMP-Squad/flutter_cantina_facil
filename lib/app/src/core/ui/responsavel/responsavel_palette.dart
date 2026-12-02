import 'package:flutter/material.dart';

/// Paleta fiel às telas de referência (bege / vinho / creme).
/// Se preferir, aponte estes valores para o seu `app_colors.dart`.
class RP {
  RP._();
  static const Color bg = Color(0xFFF3E8D6);
  static const Color card = Color(0xFFFFFCF5);
  static const Color field = Color(0xFFF6EFE3);
  static const Color border = Color(0xFFE8DCC6);
  static const Color wine = Color(0xFF641A1D);
  static const Color text = Color(0xFF3B1517);
  static const Color muted = Color(0xFF6B5650);
  static const Color avatar = Color(0xFFEBD9B5);
  static const Color pinkBg = Color(0xFFF5DAD5);
  static const Color greenBg = Color(0xFFE3EEE0);
  static const Color green = Color(0xFF2F6B45);
}

/// Estilo de texto herdando a fonte do `createTextTheme` do projeto.
TextStyle rpText(
  BuildContext context, {
  double size = 14,
  FontWeight weight = FontWeight.w400,
  Color color = RP.text,
}) {
  final TextStyle base =
      Theme.of(context).textTheme.bodyMedium ?? const TextStyle();
  return base.copyWith(fontSize: size, fontWeight: weight, color: color);
}

InputDecoration rpInput({String? hint}) {
  OutlineInputBorder b([Color c = RP.border]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: c),
      );
  return InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: RP.field,
    isDense: true,
    counterText: '',
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: b(),
    enabledBorder: b(),
    focusedBorder: b(RP.wine),
    errorBorder: b(Colors.red.shade700),
    focusedErrorBorder: b(Colors.red.shade700),
  );
}

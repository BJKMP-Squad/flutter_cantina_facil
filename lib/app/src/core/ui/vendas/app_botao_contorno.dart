import 'package:flutter/material.dart';

import'package:flutter_cantina_facil/app/src/core/ui/app_colors.dart';


/// Botão em pílula com contorno grená ("Recarregar", "Ajustar"...).
class AppBotaoContorno extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const AppBotaoContorno({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) => OutlinedButton(
    onPressed: onPressed,
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.primary,
      side: const BorderSide(color: AppColors.primary, width: 1.5),
      shape: const StadiumBorder(),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
    ),
    child: Text(text, style: const TextStyle(fontSize: 16)),
  );
}
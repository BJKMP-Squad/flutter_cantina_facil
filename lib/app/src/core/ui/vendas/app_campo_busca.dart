import 'package:flutter/material.dart';

import'package:flutter_cantina_facil/app/src/core/ui/app_colors.dart';

/// Campo de pesquisa arredondado, usado nas listas.
class AppCampoBusca extends StatelessWidget {
  final String hint;
  final ValueChanged<String> onChanged;

  const AppCampoBusca({super.key, required this.hint, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder borda(Color cor, [double largura = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: cor, width: largura),
        );

    return TextField(
      onChanged: onChanged,
      style: const TextStyle(color: AppColors.text),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.primary.withOpacity(0.35)),
        prefixIcon: const Icon(Icons.search, color: AppColors.primary),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        border: borda(AppColors.cardBorder),
        enabledBorder: borda(AppColors.cardBorder),
        focusedBorder: borda(AppColors.primary, 1.5),
      ),
    );
  }
}
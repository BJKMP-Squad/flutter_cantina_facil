import 'package:flutter/material.dart';

import'package:flutter_cantina_facil/app/src/core/ui/app_button.dart';
import'package:flutter_cantina_facil/app/src/core/ui/app_colors.dart';

class AppCarregando extends StatelessWidget {
  const AppCarregando({super.key});

  @override
  Widget build(BuildContext context) => const Center(
    child: CircularProgressIndicator(color: AppColors.primary),
  );
}

class AppEstadoVazio extends StatelessWidget {
  final IconData icone;
  final String mensagem;

  const AppEstadoVazio({
    super.key,
    required this.mensagem,
    this.icone = Icons.inbox_outlined,
  });

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icone, size: 56, color: AppColors.hint),
          const SizedBox(height: 12),
          Text(
            mensagem,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.hint, fontSize: 16),
          ),
        ],
      ),
    ),
  );
}

class AppEstadoErro extends StatelessWidget {
  final String mensagem;
  final VoidCallback onTentarNovamente;

  const AppEstadoErro({
    super.key,
    required this.onTentarNovamente,
    this.mensagem = 'Não foi possível carregar os dados.',
  });

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 56, color: AppColors.danger),
          const SizedBox(height: 12),
          Text(
            mensagem,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.text, fontSize: 16),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 220,
            child: AppButton(
              text: 'Tentar novamente',
              onPressed: onTentarNovamente,
            ),
          ),
        ],
      ),
    ),
  );
}
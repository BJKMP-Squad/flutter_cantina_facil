import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_spacing.dart';

/// Link de ajuda no rodapé das telas.
class AppHelpLink extends StatelessWidget {
  const AppHelpLink({
    super.key,
    required this.onPressed,
    this.label = 'Precisa de ajuda? Fale com o admin',
  });

  final VoidCallback onPressed;
  final String label;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.info_outline, size: 18),
      label: Text(label),
      style: TextButton.styleFrom(
        alignment: Alignment.centerLeft,
        minimumSize: const Size(0, AppSpacing.minTapTarget),
        padding: EdgeInsets.zero,
      ),
    );
  }
}

/// Ação de ajuda padrão das telas do responsável.
///
/// Não há canal de suporte configurado nesta entrega; a mensagem orienta o
/// responsável a procurar a administração da cantina.
void mostrarAjudaPadrao(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Fale com a administração da cantina para obter ajuda.'),
    ),
  );
}

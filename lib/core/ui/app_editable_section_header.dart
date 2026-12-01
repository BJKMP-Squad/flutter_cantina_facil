import 'package:material_ui/material_ui.dart';

import 'app_section_header.dart';

/// Cabeçalho de seção editável, com o botão "Editar" já posicionado.
class AppEditableSectionHeader extends StatelessWidget {
  const AppEditableSectionHeader({
    super.key,
    required this.title,
    required this.onEdit,
    this.editLabel = 'Editar',
  });

  final String title;
  final VoidCallback onEdit;
  final String editLabel;

  @override
  Widget build(BuildContext context) {
    return AppSectionHeader(
      title: title,
      actionLabel: editLabel,
      onAction: onEdit,
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../domain/entities/dependente.dart';

/// Seletor de filhos do histórico, incluindo a opção "Todos os filhos".
class HistoricoSeletorFilhos extends StatelessWidget {
  const HistoricoSeletorFilhos({
    super.key,
    required this.dependentes,
    required this.selecionadoId,
    required this.onSelected,
  });

  final List<Dependente> dependentes;

  /// `null` = todos os filhos.
  final String? selecionadoId;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    if (dependentes.isEmpty) return const SizedBox.shrink();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: ChoiceChip(
              label: const Text('Todos os filhos'),
              selected: selecionadoId == null,
              onSelected: (_) => onSelected(null),
            ),
          ),
          for (final dependente in dependentes)
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: ChoiceChip(
                key: ValueKey('historico-filho-${dependente.id}'),
                label: Text(dependente.nome),
                selected: selecionadoId == dependente.id,
                onSelected: (_) => onSelected(dependente.id),
              ),
            ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_spacing.dart';
import 'app_card.dart';
import 'models/filter_option.dart';

/// Painel de filtros do histórico: período e produto.
///
/// Não abre pickers nem guarda estado; a página recebe os callbacks e controla
/// os valores.
class AppFilterPanel extends StatelessWidget {
  const AppFilterPanel({
    super.key,
    required this.periodoLabel,
    required this.produtos,
    required this.onPeriodoPressed,
    required this.onProdutoChanged,
    required this.onLimpar,
    this.produtoSelecionadoId,
    this.titulo = 'Filtros',
  });

  final String titulo;
  final String periodoLabel;
  final List<FilterOption> produtos;
  final String? produtoSelecionadoId;
  final VoidCallback onPeriodoPressed;
  final ValueChanged<String> onProdutoChanged;
  final VoidCallback onLimpar;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(titulo, style: theme.textTheme.titleMedium)),
              TextButton(onPressed: onLimpar, child: const Text('Limpar')),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: OutlinedButton.icon(
                  onPressed: onPeriodoPressed,
                  icon: const Icon(Icons.calendar_today, size: 18),
                  label: Text(
                    periodoLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  style: OutlinedButton.styleFrom(
                    alignment: Alignment.centerLeft,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                flex: 2,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.surfaceContainer,
                    border: Border.all(color: colors.outline),
                    borderRadius: AppRadius.containerBorder,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: produtoSelecionadoId,
                        isExpanded: true,
                        hint: const Text('Todos os produtos'),
                        icon: const Icon(Icons.arrow_drop_down),
                        items: [
                          for (final produto in produtos)
                            DropdownMenuItem(
                              value: produto.id,
                              child: Text(
                                produto.label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: (id) {
                          if (id != null) onProdutoChanged(id);
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

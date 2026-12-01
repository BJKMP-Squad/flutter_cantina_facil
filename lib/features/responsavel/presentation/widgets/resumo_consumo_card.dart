import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/ui/app_card.dart';
import '../view_models/dashboard_data.dart';

/// Resumo do consumo: total gasto, compras e produto favorito.
class ResumoConsumoCard extends StatelessWidget {
  const ResumoConsumoCard({super.key, required this.data});

  final ConsumoResumoData data;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          _ResumoLinha(
            label: 'Total gasto',
            value: data.totalGastoFormatado,
            destaque: true,
          ),
          const Divider(height: AppSpacing.section),
          _ResumoLinha(label: 'Compras', value: data.contagemCompras),
          const Divider(height: AppSpacing.section),
          _ResumoLinha(
            label: 'Produto favorito',
            value: data.produtoFavoritoExibido,
          ),
        ],
      ),
    );
  }
}

class _ResumoLinha extends StatelessWidget {
  const _ResumoLinha({
    required this.label,
    required this.value,
    this.destaque = false,
  });

  final String label;
  final String value;
  final bool destaque;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: destaque
                ? theme.textTheme.titleMedium
                : theme.textTheme.bodyLarge,
          ),
        ),
      ],
    );
  }
}

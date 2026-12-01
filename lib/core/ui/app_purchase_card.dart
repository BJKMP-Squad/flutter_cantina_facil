import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_spacing.dart';
import 'models/purchase_card_data.dart';

/// Item de compra: emoji do produto, descrição, aluno/data, quantidade e valor.
class AppPurchaseCard extends StatelessWidget {
  const AppPurchaseCard({super.key, required this.data});

  final PurchaseCardData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final unidades = data.quantidade == 1 ? 'unidade' : 'unidades';

    return Semantics(
      label:
          '${data.produto}, ${data.quantidade} $unidades, '
          '${data.valorFormatado}, ${data.aluno}, ${data.dataFormatada}',
      child: ExcludeSemantics(
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.surfaceContainerHigh,
                borderRadius: AppRadius.controlBorder,
              ),
              child: Text(
                data.emoji ?? '🛒',
                style: const TextStyle(fontSize: 20),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    data.produto,
                    style: theme.textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    data.instituicao == null
                        ? '${data.aluno} · ${data.dataFormatada}'
                        : '${data.aluno} · ${data.instituicao} · ${data.dataFormatada}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(data.valorFormatado, style: theme.textTheme.labelLarge),
                if (data.quantidade > 1)
                  Text(
                    '${data.quantidade}×',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

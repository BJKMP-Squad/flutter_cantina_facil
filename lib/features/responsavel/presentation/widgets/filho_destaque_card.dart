import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/ui/app_balance_progress.dart';
import '../../../../core/ui/app_card.dart';
import '../../../../core/ui/app_status_chip.dart';
import '../view_models/dashboard_data.dart';

/// Card do filho selecionado: identificação, status, saldo e meta.
class FilhoDestaqueCard extends StatelessWidget {
  const FilhoDestaqueCard({super.key, required this.data});

  final ChildCardData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final nome = data.nome.trim();
    final inicial = nome.isEmpty ? '?' : nome[0].toUpperCase();

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: colors.surfaceContainerHigh,
                child: Text(
                  inicial,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      nome,
                      style: theme.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      '${data.instituicao} · ${data.anoTurma}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              AppStatusChip(data: data.status),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          AppBalanceProgress(
            saldoFormatado: data.saldoFormatado,
            metaFormatada: data.metaFormatada,
            progresso: data.progresso,
          ),
        ],
      ),
    );
  }
}

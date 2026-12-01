import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_spacing.dart';

/// Saldo em destaque, meta e barra de progresso.
class AppBalanceProgress extends StatelessWidget {
  const AppBalanceProgress({
    super.key,
    required this.saldoFormatado,
    required this.metaFormatada,
    required this.progresso,
  });

  final String saldoFormatado;
  final String metaFormatada;

  /// Razão saldo/meta; valores fora de 0–1 são limitados.
  final double progresso;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final valor = progresso.clamp(0.0, 1.0).toDouble();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Saldo disponível',
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        Text(saldoFormatado, style: theme.textTheme.displaySmall),
        const SizedBox(height: AppSpacing.md),
        ClipRRect(
          borderRadius: AppRadius.pillBorder,
          child: LinearProgressIndicator(
            value: valor,
            semanticsLabel: 'Saldo em relação à meta',
            semanticsValue: '${(valor * 100).round()}%',
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Meta: $metaFormatada',
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

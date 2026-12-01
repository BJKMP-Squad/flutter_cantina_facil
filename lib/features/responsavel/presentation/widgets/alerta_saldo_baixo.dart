import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_spacing.dart';
import '../view_models/dashboard_data.dart';

/// Aviso de saldo baixo. O texto sempre acompanha a cor.
class AlertaSaldoBaixo extends StatelessWidget {
  const AlertaSaldoBaixo({super.key, required this.data});

  final ChildCardData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Semantics(
      liveRegion: true,
      label:
          'Saldo baixo para ${data.nome}. '
          '${data.saldoFormatado} disponível. Meta de ${data.metaFormatada}.',
      child: ExcludeSemantics(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.errorContainer,
            borderRadius: AppRadius.containerBorder,
            border: Border.all(color: colors.error.withValues(alpha: 0.35)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.inline),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: colors.onErrorContainer,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Saldo baixo',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: colors.onErrorContainer,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        'O saldo de ${data.nome} está abaixo do limite '
                        'configurado.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onErrorContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

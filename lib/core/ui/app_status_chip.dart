import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_semantic_colors.dart';
import '../../app/theme/app_spacing.dart';
import 'models/status_badge_data.dart';

/// Pill de status: ponto colorido + rótulo textual.
///
/// O texto é sempre exibido (o status nunca depende só de cor) e a semântica
/// anuncia `Status: <rótulo>`.
class AppStatusChip extends StatelessWidget {
  const AppStatusChip({super.key, required this.data});

  final StatusBadgeData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = theme.extension<AppSemanticColors>()!;

    final (foreground, background) = switch (data.tone) {
      StatusTone.ativo => (semantic.success, semantic.successContainer),
      StatusTone.saldoBaixo => (colors.error, colors.errorContainer),
      StatusTone.inativo => (
        colors.onSurfaceVariant,
        colors.surfaceContainerHigh,
      ),
    };

    return Semantics(
      label: 'Status: ${data.label}',
      container: true,
      child: ExcludeSemantics(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: background,
            borderRadius: AppRadius.pillBorder,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm + 2,
              vertical: AppSpacing.xs + 1,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: foreground,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs + 2),
                Flexible(
                  child: Text(
                    data.label,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: foreground,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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

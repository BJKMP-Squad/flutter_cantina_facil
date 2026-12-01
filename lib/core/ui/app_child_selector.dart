import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_spacing.dart';
import 'app_status_chip.dart';
import 'models/child_selector_item.dart';

/// Lista horizontal de filhos selecionáveis, com saldo e status.
class AppChildSelector extends StatelessWidget {
  const AppChildSelector({
    super.key,
    required this.items,
    required this.onSelected,
  });

  final List<ChildSelectorItem> items;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.md),
              child: _ChildOption(item: item, onTap: () => onSelected(item.id)),
            ),
        ],
      ),
    );
  }
}

class _ChildOption extends StatelessWidget {
  const _ChildOption({required this.item, required this.onTap});

  final ChildSelectorItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final selecionado = item.selecionado;

    return Semantics(
      key: ValueKey('child-selector-${item.id}'),
      container: true,
      selected: selecionado,
      button: true,
      label: '${item.nome}, ${item.saldoFormatado}, ${item.status.label}',
      child: ExcludeSemantics(
        child: Material(
          color: selecionado ? colors.primaryContainer : colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.containerBorder,
            side: BorderSide(
              color: selecionado ? colors.primary : colors.outline,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 148),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.inline),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.nome,
                      style: theme.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      item.saldoFormatado,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    AppStatusChip(data: item.status),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

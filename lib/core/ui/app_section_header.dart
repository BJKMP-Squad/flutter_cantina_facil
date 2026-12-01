import 'package:material_ui/material_ui.dart';

/// Título de seção com ação opcional (editar, ver tudo).
class AppSectionHeader extends StatelessWidget {
  const AppSectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final action = actionLabel;
    final showAction = action != null && onAction != null;

    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: theme.textTheme.titleLarge,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (showAction) TextButton(onPressed: onAction, child: Text(action)),
      ],
    );
  }
}

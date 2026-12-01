import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_spacing.dart';
import 'models/read_only_field_data.dart';

/// Rótulo pequeno + valor, para dados que não são editados inline.
class AppReadOnlyField extends StatelessWidget {
  const AppReadOnlyField({super.key, required this.data});

  final ReadOnlyFieldData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final empty = data.isEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          data.label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          data.displayValue,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: empty ? colors.onSurfaceVariant : null,
            fontStyle: empty ? FontStyle.italic : null,
          ),
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_spacing.dart';
import 'app_read_only_field.dart';
import 'models/read_only_field_data.dart';

/// Grade responsiva de campos somente leitura.
///
/// Em larguras maiores que 420 os campos ocupam duas colunas; abaixo disso
/// ficam empilhados para não espremer rótulos longos.
class AppReadOnlyFields extends StatelessWidget {
  const AppReadOnlyFields({
    super.key,
    required this.fields,
    this.minColumnWidth = 420,
  });

  final List<ReadOnlyFieldData> fields;

  /// Largura mínima para usar duas colunas.
  final double minColumnWidth;

  @override
  Widget build(BuildContext context) {
    if (fields.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final duasColunas = constraints.maxWidth >= minColumnWidth;
        final largura = duasColunas
            ? (constraints.maxWidth - AppSpacing.lg) / 2
            : constraints.maxWidth;

        return Wrap(
          spacing: AppSpacing.lg,
          runSpacing: AppSpacing.lg,
          children: [
            for (final field in fields)
              SizedBox(
                width: largura,
                child: AppReadOnlyField(data: field),
              ),
          ],
        );
      },
    );
  }
}

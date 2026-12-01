import 'package:material_ui/material_ui.dart';

import '../../../../core/ui/app_card.dart';
import '../../../../core/ui/app_read_only_fields.dart';
import '../../../../core/ui/models/read_only_field_data.dart';

/// Card com os dados do responsável, somente leitura.
class ResponsavelDadosCard extends StatelessWidget {
  const ResponsavelDadosCard({super.key, required this.fields});

  final List<ReadOnlyFieldData> fields;

  @override
  Widget build(BuildContext context) {
    return AppCard(child: AppReadOnlyFields(fields: fields));
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../../core/ui/app_card.dart';
import '../../../../core/ui/app_empty_state.dart';
import '../../../../core/ui/app_read_only_fields.dart';
import '../../../../core/ui/models/read_only_field_data.dart';

/// Card com o endereço do responsável, ou o estado vazio quando não há nada.
class EnderecoCard extends StatelessWidget {
  const EnderecoCard({super.key, required this.fields});

  final List<ReadOnlyFieldData> fields;

  @override
  Widget build(BuildContext context) {
    final vazio = fields.isEmpty || fields.every((field) => field.isEmpty);

    return AppCard(
      child: vazio
          ? const AppEmptyState(
              icon: Icons.location_on_outlined,
              title: 'Endereço não informado',
              message: 'Toque em Editar para completar o endereço.',
            )
          : AppReadOnlyFields(fields: fields),
    );
  }
}

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/core/ui/app_read_only_field.dart';
import 'package:flutter_cantina_facil/core/ui/models/read_only_field_data.dart';

import '../../support/pump_app.dart';

void main() {
  testWidgets('mostra rótulo e valor', (tester) async {
    await pumpApp(
      tester,
      const AppReadOnlyField(
        data: ReadOnlyFieldData(label: 'E-mail', value: 'maria@exemplo.com'),
      ),
    );

    expect(find.text('E-mail'), findsOneWidget);
    expect(find.text('maria@exemplo.com'), findsOneWidget);
  });

  testWidgets('usa "Não informado" quando o valor está vazio', (tester) async {
    await pumpApp(
      tester,
      const AppReadOnlyField(
        data: ReadOnlyFieldData(label: 'Complemento', value: null),
      ),
    );

    expect(find.text('Complemento'), findsOneWidget);
    expect(find.text('Não informado'), findsOneWidget);
  });

  testWidgets('aceita placeholder customizado', (tester) async {
    await pumpApp(
      tester,
      const AppReadOnlyField(
        data: ReadOnlyFieldData(label: 'CPF', value: '   ', placeholder: '—'),
      ),
    );

    expect(find.text('—'), findsOneWidget);
  });
}

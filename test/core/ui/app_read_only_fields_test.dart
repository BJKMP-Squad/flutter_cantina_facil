import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/core/ui/app_read_only_field.dart';
import 'package:flutter_cantina_facil/core/ui/app_read_only_fields.dart';
import 'package:flutter_cantina_facil/core/ui/models/read_only_field_data.dart';

import '../../support/pump_app.dart';

void main() {
  testWidgets('renderiza os campos e o placeholder de valor vazio', (
    tester,
  ) async {
    await pumpApp(
      tester,
      const AppReadOnlyFields(
        fields: [
          ReadOnlyFieldData(label: 'Nome', value: 'Maria'),
          ReadOnlyFieldData(label: 'CEP'),
        ],
      ),
    );

    expect(find.byType(AppReadOnlyField), findsNWidgets(2));
    expect(find.text('Maria'), findsOneWidget);
    expect(find.text('Não informado'), findsOneWidget);
  });

  testWidgets('sem campos não ocupa espaço', (tester) async {
    await pumpApp(tester, const AppReadOnlyFields(fields: []));

    expect(find.byType(AppReadOnlyField), findsNothing);
  });
}

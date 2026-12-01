import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/core/ui/app_empty_state.dart';

import '../../support/pump_app.dart';

void main() {
  testWidgets('mostra título e mensagem', (tester) async {
    await pumpApp(
      tester,
      const AppEmptyState(
        title: 'Nenhuma compra',
        message: 'As compras do seu filho vão aparecer aqui.',
      ),
    );

    expect(find.text('Nenhuma compra'), findsOneWidget);
    expect(
      find.text('As compras do seu filho vão aparecer aqui.'),
      findsOneWidget,
    );
    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('mostra a ação e a dispara quando informada', (tester) async {
    var toques = 0;
    await pumpApp(
      tester,
      AppEmptyState(
        title: 'Nenhuma compra',
        message: 'Ajuste os filtros.',
        actionLabel: 'Limpar filtros',
        onAction: () => toques++,
      ),
    );

    await tester.tap(find.text('Limpar filtros'));
    await tester.pump();

    expect(toques, 1);
  });
}

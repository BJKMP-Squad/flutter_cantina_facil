import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/core/ui/app_loading_state.dart';

import '../../support/pump_app.dart';

void main() {
  testWidgets('mostra indicador e mensagem padrão', (tester) async {
    await pumpApp(tester, const AppLoadingState());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Carregando...'), findsOneWidget);
  });

  testWidgets('aceita mensagem customizada', (tester) async {
    await pumpApp(
      tester,
      const AppLoadingState(message: 'Buscando compras...'),
    );

    expect(find.text('Buscando compras...'), findsOneWidget);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/core/ui/app_bottom_nav.dart';

import '../../support/pump_app.dart';

void main() {
  testWidgets('mostra as três abas', (tester) async {
    await pumpScreen(
      tester,
      Scaffold(
        bottomNavigationBar: AppBottomNav(
          currentIndex: 0,
          onDestinationSelected: (_) {},
        ),
      ),
    );

    expect(find.text('Início'), findsOneWidget);
    expect(find.text('Dados'), findsOneWidget);
    expect(find.text('Histórico'), findsOneWidget);
  });

  testWidgets('devolve o índice da aba tocada', (tester) async {
    var indice = -1;
    await pumpScreen(
      tester,
      Scaffold(
        bottomNavigationBar: AppBottomNav(
          currentIndex: 0,
          onDestinationSelected: (i) => indice = i,
        ),
      ),
    );

    await tester.tap(find.text('Histórico'));
    await tester.pumpAndSettle();

    expect(indice, 2);
  });

  testWidgets('reflete o índice atual', (tester) async {
    await pumpScreen(
      tester,
      Scaffold(
        bottomNavigationBar: AppBottomNav(
          currentIndex: 1,
          onDestinationSelected: (_) {},
        ),
      ),
    );

    final barra = tester.widget<NavigationBar>(find.byType(NavigationBar));
    expect(barra.selectedIndex, 1);
  });
}

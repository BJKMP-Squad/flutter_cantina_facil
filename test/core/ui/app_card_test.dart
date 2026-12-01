import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/core/ui/app_card.dart';

import '../../support/pump_app.dart';

void main() {
  testWidgets('renderiza o conteúdo em um Card', (tester) async {
    await pumpApp(tester, const AppCard(child: Text('Conteúdo')));

    expect(find.byType(Card), findsOneWidget);
    expect(find.text('Conteúdo'), findsOneWidget);
  });

  testWidgets('não é clicável sem onTap', (tester) async {
    await pumpApp(tester, const AppCard(child: Text('Conteúdo')));

    expect(find.byType(InkWell), findsNothing);
  });

  testWidgets('dispara onTap quando clicado', (tester) async {
    var toques = 0;
    await pumpApp(
      tester,
      AppCard(onTap: () => toques++, child: const Text('Conteúdo')),
    );

    await tester.tap(find.text('Conteúdo'));
    await tester.pump();

    expect(toques, 1);
  });
}

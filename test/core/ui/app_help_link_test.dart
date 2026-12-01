import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/core/ui/app_help_link.dart';

import '../../support/pump_app.dart';

void main() {
  testWidgets('mostra o texto padrão de ajuda', (tester) async {
    await pumpApp(tester, AppHelpLink(onPressed: () {}));

    expect(find.text('Precisa de ajuda? Fale com o admin'), findsOneWidget);
  });

  testWidgets('dispara o callback ao tocar', (tester) async {
    var toques = 0;
    await pumpApp(tester, AppHelpLink(onPressed: () => toques++));

    await tester.tap(find.text('Precisa de ajuda? Fale com o admin'));
    await tester.pump();

    expect(toques, 1);
  });
}

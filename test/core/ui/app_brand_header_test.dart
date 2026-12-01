import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/core/ui/app_brand_header.dart';

import '../../support/pump_app.dart';

void main() {
  testWidgets('mostra logo e nome da marca', (tester) async {
    await pumpApp(tester, AppBrandHeader(onLogout: () {}));

    expect(find.byType(Image), findsOneWidget);
    expect(find.text('Cantina Fácil'), findsOneWidget);
  });

  testWidgets('dispara onLogout ao tocar em sair', (tester) async {
    var saiu = 0;
    await pumpApp(tester, AppBrandHeader(onLogout: () => saiu++));

    await tester.tap(find.byTooltip('Sair'));
    await tester.pump();

    expect(saiu, 1);
  });
}

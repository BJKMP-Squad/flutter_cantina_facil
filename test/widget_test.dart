import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/core/formatters/date_formatter.dart';

import 'support/app_harness.dart';
import 'support/fake_responsavel_repository.dart';

void main() {
  setUpAll(initializeLocaleData);

  testWidgets('mostra a home do responsável autenticado', (tester) async {
    await tester.pumpWidget(cantinaTestApp(FakeResponsavelRepository()));
    await tester.pumpAndSettle();

    expect(find.text('Olá, Maria!'), findsOneWidget);
    expect(find.text('Compras recentes'), findsOneWidget);
    expect(find.text('Ana'), findsWidgets);
  });

  testWidgets('navega entre as abas mantendo o shell', (tester) async {
    await tester.pumpWidget(cantinaTestApp(FakeResponsavelRepository()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Histórico'));
    await tester.pumpAndSettle();
    expect(find.text('Histórico de compras'), findsOneWidget);

    await tester.tap(find.text('Dados'));
    await tester.pumpAndSettle();
    expect(find.text('Dados cadastrais'), findsOneWidget);
  });

  testWidgets('sem sessão mostra a orientação de entrar', (tester) async {
    await tester.pumpWidget(
      cantinaTestApp(FakeResponsavelRepository(), autenticado: false),
    );
    await tester.pumpAndSettle();

    expect(find.text('Entrar'), findsOneWidget);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/core/ui/app_balance_progress.dart';

import '../../support/pump_app.dart';

void main() {
  testWidgets('mostra saldo, meta e progresso', (tester) async {
    await pumpApp(
      tester,
      const AppBalanceProgress(
        saldoFormatado: r'R$ 28,50',
        metaFormatada: r'R$ 50,00',
        progresso: 0.57,
      ),
    );

    expect(find.text(r'R$ 28,50'), findsOneWidget);
    expect(find.text(r'Meta: R$ 50,00'), findsOneWidget);

    final barra = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    expect(barra.value, 0.57);
  });

  testWidgets('limita o progresso entre 0 e 1', (tester) async {
    await pumpApp(
      tester,
      const AppBalanceProgress(
        saldoFormatado: r'R$ 80,00',
        metaFormatada: r'R$ 50,00',
        progresso: 1.8,
      ),
    );
    expect(
      tester
          .widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
          .value,
      1,
    );

    await pumpApp(
      tester,
      const AppBalanceProgress(
        saldoFormatado: r'R$ 0,00',
        metaFormatada: r'R$ 50,00',
        progresso: -0.2,
      ),
    );
    expect(
      tester
          .widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
          .value,
      0,
    );
  });
}

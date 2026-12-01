import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/core/ui/app_status_chip.dart';
import 'package:flutter_cantina_facil/core/ui/models/status_badge_data.dart';

import '../../support/pump_app.dart';

void main() {
  testWidgets('mostra o rótulo textual de cada status', (tester) async {
    for (final (tone, label) in [
      (StatusTone.ativo, 'Ativo'),
      (StatusTone.saldoBaixo, 'Saldo baixo'),
      (StatusTone.inativo, 'Inativo'),
    ]) {
      await pumpApp(
        tester,
        AppStatusChip(
          data: StatusBadgeData(label: label, tone: tone),
        ),
      );

      expect(find.text(label), findsOneWidget, reason: tone.name);
    }
  });

  testWidgets('expõe o status por semântica, não só por cor', (tester) async {
    final handle = tester.ensureSemantics();

    await pumpApp(
      tester,
      const AppStatusChip(
        data: StatusBadgeData(
          label: 'Saldo baixo',
          tone: StatusTone.saldoBaixo,
        ),
      ),
    );

    expect(find.bySemanticsLabel('Status: Saldo baixo'), findsOneWidget);
    handle.dispose();
  });
}

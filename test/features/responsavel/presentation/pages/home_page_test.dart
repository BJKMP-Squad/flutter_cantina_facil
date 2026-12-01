import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/core/formatters/date_formatter.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/widgets/alerta_saldo_baixo.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/widgets/filho_destaque_card.dart';

import '../../../../support/app_harness.dart';
import '../../../../support/fake_responsavel_repository.dart';

void main() {
  setUpAll(initializeLocaleData);

  testWidgets('trocar de filho atualiza destaque, alerta e compras', (
    tester,
  ) async {
    final repositorio = FakeResponsavelRepository();
    await tester.pumpWidget(cantinaTestApp(repositorio));
    await tester.pumpAndSettle();

    FilhoDestaqueCard destaque() =>
        tester.widget<FilhoDestaqueCard>(find.byType(FilhoDestaqueCard));

    expect(destaque().data.nome, 'Ana');
    expect(find.byType(AlertaSaldoBaixo), findsNothing);

    await tester.tap(find.byKey(const ValueKey('child-selector-a2')));
    await tester.pumpAndSettle();

    expect(destaque().data.nome, 'Beto');
    expect(find.byType(AlertaSaldoBaixo), findsOneWidget);
    expect(repositorio.chamadasHistorico.last.alunoId, 'a2');
    expect(repositorio.chamadasHistorico.last.limite, 3);
  });
}

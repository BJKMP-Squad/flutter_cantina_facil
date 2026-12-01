import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/core/formatters/date_formatter.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/view_models/dashboard_data.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/widgets/resumo_consumo_card.dart';

import '../../../../support/app_harness.dart';
import '../../../../support/fake_responsavel_repository.dart';

void main() {
  setUpAll(initializeLocaleData);

  testWidgets('filtra por filho e por produto e recalcula o resumo', (
    tester,
  ) async {
    final repositorio = FakeResponsavelRepository(
      historico: {
        'a1': [compraFake()],
        'a2': [
          compraFake(
            id: 'v2',
            alunoId: 'a2',
            alunoNome: 'Beto',
            totalCentavos: 1000,
          ),
        ],
      },
    );

    await tester.pumpWidget(cantinaTestApp(repositorio));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Histórico'));
    await tester.pumpAndSettle();

    ConsumoResumoData resumo() =>
        tester.widget<ResumoConsumoCard>(find.byType(ResumoConsumoCard)).data;

    expect(resumo().quantidadeCompras, 2);
    expect(resumo().totalGastoFormatado, 'R\$ 18,50');
    expect(
      repositorio.chamadasHistorico.map((chamada) => chamada.alunoId).toSet(),
      {'a1', 'a2'},
    );

    await tester.tap(find.byKey(const ValueKey('historico-filho-a1')));
    await tester.pumpAndSettle();

    expect(resumo().quantidadeCompras, 1);
    expect(resumo().totalGastoFormatado, 'R\$ 8,50');
    expect(repositorio.chamadasHistorico.last.alunoId, 'a1');

    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suco').last);
    await tester.pumpAndSettle();

    expect(repositorio.chamadasHistorico.last.alunoId, 'a1');
    expect(repositorio.chamadasHistorico.last.produtoId, 'p2');
  });
}

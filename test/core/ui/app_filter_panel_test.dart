import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/core/ui/app_filter_panel.dart';
import 'package:flutter_cantina_facil/core/ui/models/filter_option.dart';

import '../../support/pump_app.dart';

const _produtos = [
  FilterOption(id: 'p1', label: 'Cupcake'),
  FilterOption(id: 'p2', label: 'Suco'),
];

void main() {
  testWidgets('mostra título, período e hint de produto', (tester) async {
    await pumpApp(
      tester,
      AppFilterPanel(
        periodoLabel: 'Todo o período',
        produtos: _produtos,
        onPeriodoPressed: () {},
        onProdutoChanged: (_) {},
        onLimpar: () {},
      ),
    );

    expect(find.text('Filtros'), findsOneWidget);
    expect(find.text('Todo o período'), findsOneWidget);
    expect(find.text('Todos os produtos'), findsOneWidget);
  });

  testWidgets('dispara onPeriodoPressed e onLimpar', (tester) async {
    var periodo = 0;
    var limpou = 0;
    await pumpApp(
      tester,
      AppFilterPanel(
        periodoLabel: 'Novembro',
        produtos: _produtos,
        onPeriodoPressed: () => periodo++,
        onProdutoChanged: (_) {},
        onLimpar: () => limpou++,
      ),
    );

    await tester.tap(find.text('Novembro'));
    await tester.tap(find.text('Limpar'));
    await tester.pump();

    expect(periodo, 1);
    expect(limpou, 1);
  });

  testWidgets('seleciona produto e devolve o id', (tester) async {
    String? produto;
    await pumpApp(
      tester,
      AppFilterPanel(
        periodoLabel: 'Todo o período',
        produtos: _produtos,
        onPeriodoPressed: () {},
        onProdutoChanged: (id) => produto = id,
        onLimpar: () {},
      ),
    );

    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cupcake').last);
    await tester.pumpAndSettle();

    expect(produto, 'p1');
  });

  testWidgets('mostra o produto já selecionado', (tester) async {
    await pumpApp(
      tester,
      AppFilterPanel(
        periodoLabel: 'Todo o período',
        produtos: _produtos,
        produtoSelecionadoId: 'p2',
        onPeriodoPressed: () {},
        onProdutoChanged: (_) {},
        onLimpar: () {},
      ),
    );

    expect(find.text('Suco'), findsOneWidget);
  });
}

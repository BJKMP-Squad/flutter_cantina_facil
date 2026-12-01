import 'dart:ui' show Tristate;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/core/ui/app_child_selector.dart';
import 'package:flutter_cantina_facil/core/ui/models/child_selector_item.dart';
import 'package:flutter_cantina_facil/core/ui/models/status_badge_data.dart';

import '../../support/pump_app.dart';

const _items = [
  ChildSelectorItem(
    id: 'a1',
    nome: 'Lucas',
    saldoFormatado: r'R$ 28,50',
    status: StatusBadgeData(label: 'Ativo', tone: StatusTone.ativo),
    selecionado: true,
  ),
  ChildSelectorItem(
    id: 'a2',
    nome: 'Sofia',
    saldoFormatado: r'R$ 8,00',
    status: StatusBadgeData(label: 'Saldo baixo', tone: StatusTone.saldoBaixo),
  ),
];

void main() {
  testWidgets('mostra nome e saldo de cada filho', (tester) async {
    await pumpApp(tester, AppChildSelector(items: _items, onSelected: (_) {}));

    expect(find.text('Lucas'), findsOneWidget);
    expect(find.text('Sofia'), findsOneWidget);
    expect(find.text(r'R$ 28,50'), findsOneWidget);
    expect(find.text(r'R$ 8,00'), findsOneWidget);
  });

  testWidgets('dispara onSelected com o id do filho tocado', (tester) async {
    String? selecionado;
    await pumpApp(
      tester,
      AppChildSelector(items: _items, onSelected: (id) => selecionado = id),
    );

    await tester.tap(find.text('Sofia'));
    await tester.pump();

    expect(selecionado, 'a2');
  });

  testWidgets('marca o item selecionado na semântica', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpApp(tester, AppChildSelector(items: _items, onSelected: (_) {}));

    final selecionado = tester.getSemantics(
      find.byKey(const ValueKey('child-selector-a1')),
    );
    final naoSelecionado = tester.getSemantics(
      find.byKey(const ValueKey('child-selector-a2')),
    );

    expect(selecionado.flagsCollection.isSelected, Tristate.isTrue);
    expect(naoSelecionado.flagsCollection.isSelected, isNot(Tristate.isTrue));
    handle.dispose();
  });
}

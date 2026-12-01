import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/core/ui/app_purchase_card.dart';
import 'package:flutter_cantina_facil/core/ui/app_purchase_list.dart';
import 'package:flutter_cantina_facil/core/ui/models/purchase_card_data.dart';

import '../../support/pump_app.dart';

const _compras = [
  PurchaseCardData(
    produto: 'Cupcake',
    aluno: 'Lucas',
    dataFormatada: '30/11/2026 às 14:05',
    quantidade: 1,
    valorFormatado: r'R$ 6,50',
  ),
  PurchaseCardData(
    produto: 'Suco',
    aluno: 'Sofia',
    dataFormatada: '29/11/2026 às 10:00',
    quantidade: 1,
    valorFormatado: r'R$ 4,00',
  ),
];

void main() {
  testWidgets('renderiza um card por compra', (tester) async {
    await pumpApp(tester, const AppPurchaseList(items: _compras));

    expect(find.byType(AppPurchaseCard), findsNWidgets(2));
    expect(find.text('Cupcake'), findsOneWidget);
    expect(find.text('Suco'), findsOneWidget);
  });

  testWidgets('lista vazia mostra estado vazio', (tester) async {
    await pumpApp(
      tester,
      const AppPurchaseList(
        items: [],
        emptyTitle: 'Nenhuma compra',
        emptyMessage: 'As compras vão aparecer aqui.',
      ),
    );

    expect(find.text('Nenhuma compra'), findsOneWidget);
    expect(find.text('As compras vão aparecer aqui.'), findsOneWidget);
    expect(find.byType(AppPurchaseCard), findsNothing);
  });
}

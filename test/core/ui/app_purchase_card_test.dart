import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/core/ui/app_purchase_card.dart';
import 'package:flutter_cantina_facil/core/ui/models/purchase_card_data.dart';

import '../../support/pump_app.dart';

void main() {
  testWidgets('mostra produto, aluno, data, quantidade e valor', (
    tester,
  ) async {
    await pumpApp(
      tester,
      const AppPurchaseCard(
        data: PurchaseCardData(
          produto: 'Cupcake de Chocolate',
          emoji: '🧁',
          aluno: 'Lucas',
          dataFormatada: '30/11/2026 às 14:05',
          quantidade: 2,
          valorFormatado: r'R$ 13,50',
        ),
      ),
    );

    expect(find.text('Cupcake de Chocolate'), findsOneWidget);
    expect(find.text('🧁'), findsOneWidget);
    expect(find.textContaining('Lucas'), findsOneWidget);
    expect(find.textContaining('30/11/2026'), findsOneWidget);
    expect(find.textContaining('2'), findsWidgets);
    expect(find.text(r'R$ 13,50'), findsOneWidget);
  });

  testWidgets('sem emoji usa um marcador padrão', (tester) async {
    await pumpApp(
      tester,
      const AppPurchaseCard(
        data: PurchaseCardData(
          produto: 'Suco',
          aluno: 'Sofia',
          dataFormatada: '29/11/2026 às 10:00',
          quantidade: 1,
          valorFormatado: r'R$ 4,00',
        ),
      ),
    );

    expect(find.text('🛒'), findsOneWidget);
  });
}

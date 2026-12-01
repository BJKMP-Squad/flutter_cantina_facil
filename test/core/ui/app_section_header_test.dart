import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/core/ui/app_section_header.dart';
import 'package:flutter_cantina_facil/core/ui/app_editable_section_header.dart';

import '../../support/pump_app.dart';

void main() {
  group('AppSectionHeader', () {
    testWidgets('mostra apenas o título quando não há ação', (tester) async {
      await pumpApp(tester, const AppSectionHeader(title: 'Compras recentes'));

      expect(find.text('Compras recentes'), findsOneWidget);
      expect(find.byType(TextButton), findsNothing);
    });

    testWidgets('mostra a ação e a dispara', (tester) async {
      var toques = 0;
      await pumpApp(
        tester,
        AppSectionHeader(
          title: 'Compras recentes',
          actionLabel: 'Ver tudo',
          onAction: () => toques++,
        ),
      );

      expect(find.text('Compras recentes'), findsOneWidget);
      expect(find.text('Ver tudo'), findsOneWidget);

      await tester.tap(find.text('Ver tudo'));
      await tester.pump();

      expect(toques, 1);
    });
  });

  group('AppEditableSectionHeader', () {
    testWidgets('mostra o botão Editar e o dispara', (tester) async {
      var toques = 0;
      await pumpApp(
        tester,
        AppEditableSectionHeader(
          title: 'Dados do responsável',
          onEdit: () => toques++,
        ),
      );

      expect(find.text('Dados do responsável'), findsOneWidget);
      expect(find.text('Editar'), findsOneWidget);

      await tester.tap(find.text('Editar'));
      await tester.pump();

      expect(toques, 1);
    });

    testWidgets('aceita rótulo de edição customizado', (tester) async {
      await pumpApp(
        tester,
        AppEditableSectionHeader(
          title: 'Dependentes',
          editLabel: 'Alterar',
          onEdit: () {},
        ),
      );

      expect(find.text('Alterar'), findsOneWidget);
    });
  });
}

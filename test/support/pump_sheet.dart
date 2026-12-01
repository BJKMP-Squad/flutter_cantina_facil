import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/app/theme/app_theme.dart';

/// Abre [sheet] em um `showModalBottomSheet`, como as páginas fazem.
///
/// [withOverrides] embrulha o `MaterialApp` (normalmente em um `ProviderScope`)
/// sem expor o tipo `Override`, que não é exportado pelo Riverpod 3.5.
Future<void> pumpBottomSheet(
  WidgetTester tester,
  Widget sheet, {
  Widget Function(Widget child)? withOverrides,
  Size size = const Size(390, 844),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final envolver = withOverrides ?? (Widget child) => child;

  await tester.pumpWidget(
    envolver(
      MaterialApp(
        theme: AppTheme.light,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: FilledButton(
                onPressed: () => showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  useSafeArea: true,
                  builder: (_) => sheet,
                ),
                child: const Text('Abrir editor'),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  await tester.tap(find.text('Abrir editor'));
  await tester.pumpAndSettle();
}

/// Torna o botão de salvar visível antes do toque (sheets são roláveis).
Future<void> tapSalvar(WidgetTester tester) async {
  await tester.ensureVisible(find.text('Salvar alterações'));
  await tester.tap(find.text('Salvar alterações'));
  await tester.pumpAndSettle();
}

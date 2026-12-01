import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/features/responsavel/presentation/mappers/view_mappers.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/providers/responsavel_repository_provider.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/widgets/dependente_edit_sheet.dart';

import '../../../../support/fake_responsavel_repository.dart';
import '../../../../support/pump_sheet.dart';

void main() {
  late FakeResponsavelRepository repositorio;

  setUp(() => repositorio = FakeResponsavelRepository());

  Future<void> abrir(WidgetTester tester) {
    return pumpBottomSheet(
      tester,
      DependenteEditSheet(
        dependente: dependenteResumoFrom(repositorio.dependentes.first),
      ),
      withOverrides: (child) => ProviderScope(
        overrides: [
          responsavelRepositoryProvider.overrideWithValue(repositorio),
        ],
        child: child,
      ),
    );
  }

  testWidgets('nome vazio mostra erro e não envia', (tester) async {
    await abrir(tester);

    await tester.enterText(find.byKey(const ValueKey('dependente-nome')), '');
    await tapSalvar(tester);

    expect(repositorio.dependentesSalvos, isEmpty);
    expect(find.text('Informe o nome.'), findsOneWidget);
    expect(find.byType(DependenteEditSheet), findsOneWidget);
  });

  testWidgets('salva nome e série do dependente', (tester) async {
    await abrir(tester);

    await tester.enterText(
      find.byKey(const ValueKey('dependente-serie')),
      '4º ano',
    );
    await tapSalvar(tester);

    expect(repositorio.dependentesSalvos.single.alunoId, 'a1');
    expect(repositorio.dependentesSalvos.single.nome, 'Ana');
    expect(repositorio.dependentesSalvos.single.serie, '4º ano');
    expect(find.byType(DependenteEditSheet), findsNothing);
  });
}

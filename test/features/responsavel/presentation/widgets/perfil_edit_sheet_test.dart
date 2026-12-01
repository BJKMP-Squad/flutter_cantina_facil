import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/core/error/failure.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/providers/responsavel_repository_provider.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/widgets/perfil_edit_sheet.dart';

import '../../../../support/fake_responsavel_repository.dart';
import '../../../../support/pump_sheet.dart';

void main() {
  late FakeResponsavelRepository repositorio;

  setUp(() => repositorio = FakeResponsavelRepository());

  Future<void> abrir(WidgetTester tester) {
    return pumpBottomSheet(
      tester,
      PerfilEditSheet(responsavel: repositorio.perfil),
      withOverrides: (child) => ProviderScope(
        overrides: [
          responsavelRepositoryProvider.overrideWithValue(repositorio),
        ],
        child: child,
      ),
    );
  }

  testWidgets('telefone inválido mostra erro e não envia', (tester) async {
    await abrir(tester);

    await tester.enterText(find.byKey(const ValueKey('perfil-celular')), '123');
    await tapSalvar(tester);

    expect(repositorio.perfisSalvos, isEmpty);
    expect(
      find.text('Informe um telefone com DDD (10 ou 11 dígitos).'),
      findsOneWidget,
    );
    expect(find.byType(PerfilEditSheet), findsOneWidget);
  });

  testWidgets('salva com telefone e CEP normalizados em dígitos', (
    tester,
  ) async {
    await abrir(tester);

    await tester.enterText(
      find.byKey(const ValueKey('perfil-nome')),
      'Maria Souza',
    );
    await tapSalvar(tester);

    final input = repositorio.perfisSalvos.single;
    expect(input.nome, 'Maria Souza');
    expect(input.celular, '11912345678');
    expect(input.contatoAlternativoCelular, '11987654321');
    expect(input.endereco?.cep, '01001000');
    expect(find.byType(PerfilEditSheet), findsNothing);
  });

  testWidgets('erro do repositório mantém a sheet e mostra a mensagem', (
    tester,
  ) async {
    repositorio.erroAtualizarPerfil = const Failure.network();
    await abrir(tester);

    await tapSalvar(tester);

    expect(
      find.text('Sem conexão. Verifique sua internet e tente novamente.'),
      findsOneWidget,
    );
    expect(find.byType(PerfilEditSheet), findsOneWidget);
  });
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/experimental/mutation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/core/error/failure.dart';
import 'package:flutter_cantina_facil/core/session/sessao.dart';
import 'package:flutter_cantina_facil/core/session/sessao_provider.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/atualizar_perfil_input.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/responsavel.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/mutations/dependente_mutations.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/mutations/perfil_mutations.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/mutations/sessao_mutations.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/providers/dados_cadastrais_provider.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/providers/dependentes_provider.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/providers/historico_providers.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/providers/responsavel_repository_provider.dart';

import '../../../../support/fake_responsavel_repository.dart';

ProviderContainer _container(
  FakeResponsavelRepository fake, {
  SessaoListenable? sessao,
}) {
  return ProviderContainer.test(
    overrides: [
      responsavelRepositoryProvider.overrideWithValue(fake),
      if (sessao != null) sessaoProvider.overrideWithValue(sessao),
    ],
  );
}

void main() {
  group('salvarPerfil', () {
    test(
      'expõe pending/success, salva e invalida os dados cadastrais',
      () async {
        final fake = FakeResponsavelRepository();
        final container = _container(fake);
        final assinatura = container.listen(salvarPerfilMutation, (_, _) {});
        addTearDown(assinatura.close);
        await container.read(dadosCadastraisProvider.future);
        expect(fake.chamadasPerfil, 1);

        const input = AtualizarPerfilInput(
          nome: 'Maria Souza',
          celular: '11999998888',
        );
        final execucao = salvarPerfil(container, input);

        expect(
          container.read(salvarPerfilMutation),
          isA<MutationPending<Responsavel>>(),
        );

        final resultado = await execucao;

        expect(resultado?.nome, 'Maria Souza');
        expect(
          container.read(salvarPerfilMutation),
          isA<MutationSuccess<Responsavel>>(),
        );
        expect(fake.perfisSalvos.single.nome, 'Maria Souza');

        await container.read(dadosCadastraisProvider.future);
        expect(fake.chamadasPerfil, 2);
      },
    );

    test('failure vira MutationError sem invalidar os dados', () async {
      final fake = FakeResponsavelRepository()
        ..erroAtualizarPerfil = const Failure.validation('Nome inválido.');
      final container = _container(fake);
      final assinatura = container.listen(salvarPerfilMutation, (_, _) {});
      addTearDown(assinatura.close);
      await container.read(dadosCadastraisProvider.future);

      final resultado = await salvarPerfil(
        container,
        const AtualizarPerfilInput(nome: '', celular: ''),
      );

      expect(resultado, isNull);
      final estado = container.read(salvarPerfilMutation);
      expect(estado, isA<MutationError<Responsavel>>());
      expect(
        (estado as MutationError<Responsavel>).error,
        const Failure.validation('Nome inválido.'),
      );

      await container.read(dadosCadastraisProvider.future);
      expect(fake.chamadasPerfil, 1);
    });
  });

  group('salvarDependente', () {
    test('salva e invalida lista e dados cadastrais', () async {
      final fake = FakeResponsavelRepository();
      final container = _container(fake);
      final assinatura = container.listen(salvarDependenteMutation, (_, _) {});
      addTearDown(assinatura.close);
      await container.read(dadosCadastraisProvider.future);
      expect(fake.chamadasDependentes, 1);

      final execucao = salvarDependente(
        container,
        alunoId: 'a1',
        nome: 'Ana Clara',
        serie: '4º ano',
      );
      expect(container.read(salvarDependenteMutation).isPending, isTrue);

      final resultado = await execucao;

      expect(resultado?.nome, 'Ana Clara');
      expect(resultado?.instituicao, 'Colégio Aurora');
      expect(resultado?.anoTurma, '4º ano');
      expect(fake.dependentesSalvos.single.alunoId, 'a1');

      final dependentes = await container.read(dependentesProvider.future);
      expect(dependentes.first.nome, 'Ana Clara');
      expect(fake.chamadasDependentes, 2);
    });

    test('failure vira MutationError', () async {
      final fake = FakeResponsavelRepository()
        ..erroAtualizarDependente = const Failure.forbidden();
      final container = _container(fake);
      final assinatura = container.listen(salvarDependenteMutation, (_, _) {});
      addTearDown(assinatura.close);
      await container.read(dependentesProvider.future);

      final resultado = await salvarDependente(
        container,
        alunoId: 'a1',
        nome: 'Ana',
        serie: '3º ano',
      );

      expect(resultado, isNull);
      expect(container.read(salvarDependenteMutation).hasError, isTrue);
    });
  });

  group('sair', () {
    test('encerra a sessão, limpa filtros e invalida os dados', () async {
      var saiu = false;
      final sessao = SessaoListenable(
        autenticado: true,
        aoSair: () async => saiu = true,
      );
      final fake = FakeResponsavelRepository();
      final container = _container(fake, sessao: sessao);
      final assinatura = container.listen(sairMutation, (_, _) {});
      addTearDown(assinatura.close);
      await container.read(dependentesProvider.future);
      container.read(historicoFiltrosProvider.notifier).selecionarAluno('a1');

      await sair(container);

      expect(saiu, isTrue);
      expect(sessao.autenticado, isFalse);
      expect(container.read(sairMutation).isSuccess, isTrue);
      expect(container.read(historicoFiltrosProvider).estaVazio, isTrue);

      await container.read(dependentesProvider.future);
      expect(fake.chamadasDependentes, 2);
    });

    test(
      'falha no signOut vira MutationError, mas ainda limpa a memória',
      () async {
        final sessao = SessaoListenable(
          autenticado: true,
          aoSair: () async => throw const Failure.network(),
        );
        final container = _container(
          FakeResponsavelRepository(),
          sessao: sessao,
        );
        final assinatura = container.listen(sairMutation, (_, _) {});
        addTearDown(assinatura.close);
        await container.read(dependentesProvider.future);
        container.read(historicoFiltrosProvider.notifier).selecionarAluno('a1');

        await sair(container);

        expect(sessao.autenticado, isTrue);
        expect(container.read(sairMutation).hasError, isTrue);
        expect(container.read(historicoFiltrosProvider).estaVazio, isTrue);
      },
    );
  });
}

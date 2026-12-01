import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/core/error/failure.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/providers/compras_recentes_provider.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/providers/dados_cadastrais_provider.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/providers/dependentes_provider.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/providers/historico_providers.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/providers/responsavel_repository_provider.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/providers/retry_policy.dart';

import '../../../../support/fake_responsavel_repository.dart';

ProviderContainer _container(FakeResponsavelRepository fake) {
  return ProviderContainer.test(
    overrides: [responsavelRepositoryProvider.overrideWithValue(fake)],
  );
}

void main() {
  group('retryOnNetwork', () {
    test('não repete erros que não são de rede', () {
      for (final erro in [
        const Failure.auth(),
        const Failure.forbidden(),
        const Failure.notFound(),
        const Failure.validation('inválido'),
        const Failure.migrationMissing(),
        const Failure.unknown(),
        StateError('boom'),
      ]) {
        expect(retryOnNetwork(0, erro), isNull, reason: '$erro');
      }
    });

    test('repete rede com espera crescente, no máximo duas vezes', () {
      expect(retryOnNetwork(0, const Failure.network()), isNotNull);
      expect(retryOnNetwork(1, const Failure.network()), isNotNull);
      expect(retryOnNetwork(2, const Failure.network()), isNull);

      final primeira = retryOnNetwork(0, const Failure.network())!;
      final segunda = retryOnNetwork(1, const Failure.network())!;
      expect(segunda, greaterThan(primeira));
    });
  });

  group('dependentesProvider', () {
    test('devolve os filhos do repositório', () async {
      final fake = FakeResponsavelRepository();
      final container = _container(fake);

      final dependentes = await container.read(dependentesProvider.future);

      expect(dependentes.map((d) => d.id), ['a1', 'a2']);
      expect(fake.chamadasDependentes, 1);
    });

    test('propaga Failure sem repetir quando não é rede', () async {
      final fake = FakeResponsavelRepository()
        ..erroDependentes = const Failure.forbidden();
      final container = _container(fake);

      await expectLater(
        container.read(dependentesProvider.future),
        throwsA(isA<Failure>()),
      );
      expect(fake.chamadasDependentes, 1);
    });
  });

  group('filhoSelecionadoProvider', () {
    test('começa no primeiro filho', () async {
      final container = _container(FakeResponsavelRepository());
      await container.read(dependentesProvider.future);

      expect(container.read(filhoSelecionadoProvider), 'a1');
    });

    test('preserva a seleção quando a lista recarrega', () async {
      final fake = FakeResponsavelRepository();
      final container = _container(fake);
      await container.read(dependentesProvider.future);

      container.read(filhoSelecionadoProvider.notifier).selecionar('a2');
      expect(container.read(filhoSelecionadoProvider), 'a2');

      fake.dependentes = [dependenteFake(), dependenteFake(id: 'a2')];
      container.invalidate(dependentesProvider);
      await container.read(dependentesProvider.future);

      expect(container.read(filhoSelecionadoProvider), 'a2');
    });

    test('cai para o primeiro quando o selecionado some', () async {
      final fake = FakeResponsavelRepository();
      final container = _container(fake);
      await container.read(dependentesProvider.future);

      container.read(filhoSelecionadoProvider.notifier).selecionar('a2');
      fake.dependentes = [dependenteFake()];
      container.invalidate(dependentesProvider);
      await container.read(dependentesProvider.future);

      expect(container.read(filhoSelecionadoProvider), 'a1');
    });

    test('ignora id que não pertence ao responsável', () async {
      final container = _container(FakeResponsavelRepository());
      await container.read(dependentesProvider.future);

      container.read(filhoSelecionadoProvider.notifier).selecionar('a2');
      container.read(filhoSelecionadoProvider.notifier).selecionar('intruso');

      expect(container.read(filhoSelecionadoProvider), 'a2');
    });

    test('fica nulo quando não há filhos', () async {
      final fake = FakeResponsavelRepository(dependentes: []);
      final container = _container(fake);
      await container.read(dependentesProvider.future);

      expect(container.read(filhoSelecionadoProvider), isNull);
    });
  });

  group('dadosCadastraisProvider', () {
    test('combina perfil e dependentes', () async {
      final container = _container(FakeResponsavelRepository());

      final dados = await container.read(dadosCadastraisProvider.future);

      expect(dados.responsavel.nome, 'Maria Silva');
      expect(dados.dependentes.map((d) => d.nome), ['Ana', 'Beto']);
    });

    test('propaga erro do perfil', () async {
      final fake = FakeResponsavelRepository()
        ..erroPerfil = const Failure.notFound();
      final container = _container(fake);

      Future<void> ler() async {
        await container.read(dadosCadastraisProvider.future);
      }

      await expectLater(ler(), throwsA(const Failure.notFound()));
    });
  });

  group('historicoFiltrosProvider', () {
    test('começa vazio e acumula filtros', () {
      final container = _container(FakeResponsavelRepository());
      final notifier = container.read(historicoFiltrosProvider.notifier);

      expect(container.read(historicoFiltrosProvider).estaVazio, isTrue);

      notifier.selecionarAluno('a1');
      notifier.selecionarPeriodo(
        DateTime(2026, 11, 1, 18),
        DateTime(2026, 11, 30, 23),
      );
      notifier.selecionarProduto('p1');

      final filtros = container.read(historicoFiltrosProvider);
      expect(filtros.alunoId, 'a1');
      expect(filtros.dataInicio, DateTime(2026, 11, 1));
      expect(filtros.dataFim, DateTime(2026, 11, 30));
      expect(filtros.produtoId, 'p1');
    });

    test('limpar zera todos os filtros', () {
      final container = _container(FakeResponsavelRepository());
      final notifier = container.read(historicoFiltrosProvider.notifier)
        ..selecionarAluno('a1')
        ..selecionarProduto('p1');

      notifier.limpar();

      expect(container.read(historicoFiltrosProvider).estaVazio, isTrue);
    });
  });

  group('produtosDisponiveisProvider', () {
    test('lista produtos para o filtro', () async {
      final container = _container(FakeResponsavelRepository());

      final produtos = await container.read(produtosDisponiveisProvider.future);

      expect(produtos.map((p) => p.nome), ['Pão de queijo', 'Suco']);
    });
  });

  group('historicoProvider', () {
    test('filtra por filho, período e produto e ordena', () async {
      final fake = FakeResponsavelRepository()
        ..historico = {
          'a2': [
            compraFake(
              id: 'v1',
              alunoId: 'a2',
              alunoNome: 'Beto',
              dataHora: DateTime(2026, 11, 10),
              totalCentavos: 500,
            ),
            compraFake(
              id: 'v2',
              alunoId: 'a2',
              alunoNome: 'Beto',
              dataHora: DateTime(2026, 11, 20),
              totalCentavos: 700,
            ),
          ],
        };
      final container = _container(fake);
      container.read(historicoFiltrosProvider.notifier)
        ..selecionarAluno('a2')
        ..selecionarPeriodo(DateTime(2026, 11, 1), DateTime(2026, 11, 30))
        ..selecionarProduto('p1');

      final historico = await container.read(historicoProvider.future);

      expect(historico.compras.map((c) => c.id), ['v2', 'v1']);
      expect(historico.resumo.totalGasto.centavos, 1200);
      expect(fake.chamadasHistorico, hasLength(1));
      final chamada = fake.chamadasHistorico.single;
      expect(chamada.alunoId, 'a2');
      expect(chamada.dataInicio, DateTime(2026, 11, 1));
      expect(chamada.dataFim, DateTime(2026, 11, 30));
      expect(chamada.produtoId, 'p1');
    });

    test('todos os filhos: uma consulta por aluno e lista mesclada', () async {
      final fake = FakeResponsavelRepository()
        ..historico = {
          'a1': [
            compraFake(
              id: 'v1',
              dataHora: DateTime(2026, 11, 10),
              totalCentavos: 500,
            ),
          ],
          'a2': [
            compraFake(
              id: 'v2',
              alunoId: 'a2',
              alunoNome: 'Beto',
              dataHora: DateTime(2026, 11, 25),
              totalCentavos: 700,
            ),
          ],
        };
      final container = _container(fake);

      final historico = await container.read(historicoProvider.future);

      expect(historico.compras.map((c) => c.id), ['v2', 'v1']);
      expect(historico.resumo.quantidadeCompras, 2);
      expect(fake.chamadasHistorico.map((c) => c.alunoId), ['a1', 'a2']);
    });

    test('sem filhos devolve lista vazia sem consultar', () async {
      final fake = FakeResponsavelRepository(dependentes: []);
      final container = _container(fake);

      final historico = await container.read(historicoProvider.future);

      expect(historico.vazio, isTrue);
      expect(historico.resumo.totalGasto.centavos, 0);
      expect(fake.chamadasHistorico, isEmpty);
    });
  });

  group('comprasRecentesProvider', () {
    test('sem filho selecionado devolve vazio sem consultar', () async {
      final fake = FakeResponsavelRepository(dependentes: []);
      final container = _container(fake);
      await container.read(dependentesProvider.future);

      final compras = await container.read(comprasRecentesProvider.future);

      expect(compras, isEmpty);
      expect(fake.chamadasHistorico, isEmpty);
    });

    test('busca as compras recentes do filho selecionado', () async {
      final fake = FakeResponsavelRepository()
        ..historico = {
          'a1': [
            compraFake(id: 'v1', dataHora: DateTime(2026, 11, 1)),
            compraFake(id: 'v2', dataHora: DateTime(2026, 11, 2)),
            compraFake(id: 'v3', dataHora: DateTime(2026, 11, 3)),
            compraFake(id: 'v4', dataHora: DateTime(2026, 11, 4)),
          ],
        };
      final container = _container(fake);
      await container.read(dependentesProvider.future);

      final compras = await container.read(comprasRecentesProvider.future);

      expect(compras.map((c) => c.id), ['v4', 'v3', 'v2']);
      expect(fake.chamadasHistorico.single.alunoId, 'a1');
      expect(fake.chamadasHistorico.single.limite, comprasRecentesLimite);
    });
  });
}

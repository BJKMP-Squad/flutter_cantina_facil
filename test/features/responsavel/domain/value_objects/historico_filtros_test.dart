import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/historico_filtros.dart';

void main() {
  group('HistoricoFiltros', () {
    test('vazio não tem filtros', () {
      final filtros = HistoricoFiltros();

      expect(filtros.alunoId, isNull);
      expect(filtros.dataInicio, isNull);
      expect(filtros.dataFim, isNull);
      expect(filtros.produtoId, isNull);
      expect(filtros.estaVazio, isTrue);
      expect(filtros.temPeriodo, isFalse);
    });

    test('deixa de ser vazio com qualquer filtro', () {
      expect(HistoricoFiltros(alunoId: 'a1').estaVazio, isFalse);
      expect(HistoricoFiltros(produtoId: 'p1').estaVazio, isFalse);
      expect(
        HistoricoFiltros(
          dataInicio: DateTime(2026, 11, 1),
          dataFim: DateTime(2026, 11, 30),
        ).estaVazio,
        isFalse,
      );
    });

    test('normaliza o período para o início do dia', () {
      final filtros = HistoricoFiltros(
        dataInicio: DateTime(2026, 11, 1, 14, 30),
        dataFim: DateTime(2026, 11, 30, 23, 59),
      );

      expect(filtros.dataInicio, DateTime(2026, 11, 1));
      expect(filtros.dataFim, DateTime(2026, 11, 30));
      expect(filtros.periodoCompleto, isTrue);
    });

    test('aceita o mesmo dia com horários diferentes', () {
      expect(
        () => HistoricoFiltros(
          dataInicio: DateTime(2026, 11, 30, 18),
          dataFim: DateTime(2026, 11, 30, 8),
        ),
        returnsNormally,
      );
    });

    test('exige as duas datas do período', () {
      expect(
        () => HistoricoFiltros(dataInicio: DateTime(2026, 11, 1)),
        throwsArgumentError,
      );
      expect(
        () => HistoricoFiltros(dataFim: DateTime(2026, 11, 30)),
        throwsArgumentError,
      );
    });

    test('rejeita início depois do fim', () {
      expect(
        () => HistoricoFiltros(
          dataInicio: DateTime(2026, 12, 1),
          dataFim: DateTime(2026, 11, 30),
        ),
        throwsArgumentError,
      );
    });

    test('copyWith preserva os campos não informados', () {
      final original = HistoricoFiltros(
        alunoId: 'a1',
        dataInicio: DateTime(2026, 11, 1),
        dataFim: DateTime(2026, 11, 30),
        produtoId: 'p1',
      );

      final comProduto = original.copyWith(produtoId: 'p2');

      expect(comProduto.alunoId, 'a1');
      expect(comProduto.produtoId, 'p2');
      expect(comProduto.dataInicio, DateTime(2026, 11, 1));
      expect(comProduto.dataFim, DateTime(2026, 11, 30));
    });

    test('copyWith com null explícito limpa o campo', () {
      final original = HistoricoFiltros(alunoId: 'a1', produtoId: 'p1');

      final semProduto = original.copyWith(produtoId: null);
      expect(semProduto.produtoId, isNull);
      expect(semProduto.alunoId, 'a1');

      final semAluno = original.copyWith(alunoId: null);
      expect(semAluno.alunoId, isNull);
      expect(semAluno.produtoId, 'p1');
    });

    test('copyWith limpa o período inteiro de uma vez', () {
      final original = HistoricoFiltros(
        alunoId: 'a1',
        dataInicio: DateTime(2026, 11, 1),
        dataFim: DateTime(2026, 11, 30),
      );

      final semPeriodo = original.copyWith(dataInicio: null, dataFim: null);

      expect(semPeriodo.dataInicio, isNull);
      expect(semPeriodo.dataFim, isNull);
      expect(semPeriodo.alunoId, 'a1');
    });

    test('copyWith não deixa período pela metade', () {
      final original = HistoricoFiltros(
        dataInicio: DateTime(2026, 11, 1),
        dataFim: DateTime(2026, 11, 30),
      );

      expect(() => original.copyWith(dataInicio: null), throwsArgumentError);
      expect(
        () => original.copyWith(dataFim: DateTime(2026, 10, 1)),
        throwsArgumentError,
      );
    });

    test('limpar zera todos os filtros', () {
      final filtros = HistoricoFiltros(
        alunoId: 'a1',
        dataInicio: DateTime(2026, 11, 1),
        dataFim: DateTime(2026, 11, 30),
        produtoId: 'p1',
      );

      expect(filtros.limpar().estaVazio, isTrue);
      expect(filtros.limpar(), HistoricoFiltros());
    });

    test('compara por valor', () {
      final um = HistoricoFiltros(
        alunoId: 'a1',
        dataInicio: DateTime(2026, 11, 1),
        dataFim: DateTime(2026, 11, 30),
        produtoId: 'p1',
      );
      final outro = HistoricoFiltros(
        alunoId: 'a1',
        dataInicio: DateTime(2026, 11, 1),
        dataFim: DateTime(2026, 11, 30),
        produtoId: 'p1',
      );

      expect(um, outro);
      expect(um.hashCode, outro.hashCode);
      expect(um, isNot(outro.copyWith(produtoId: 'p2')));
    });
  });
}

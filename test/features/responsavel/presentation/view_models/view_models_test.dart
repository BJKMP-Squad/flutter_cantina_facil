import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/entities/compra.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/dependente.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/responsavel.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/money.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/view_models/dados_cadastrais.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/view_models/historico_consumo.dart';

void main() {
  test('HistoricoConsumo calcula o resumo a partir da lista', () {
    final compras = [
      Compra(
        id: 'v1',
        dataHora: DateTime(2026, 11, 30),
        alunoId: 'a1',
        alunoNome: 'Lucas',
        instituicao: 'E.M. Girassol',
        total: const Money.fromCentavos(1000),
      ),
      Compra(
        id: 'v2',
        dataHora: DateTime(2026, 11, 29),
        alunoId: 'a1',
        alunoNome: 'Lucas',
        instituicao: 'E.M. Girassol',
        total: const Money.fromCentavos(500),
      ),
    ];

    final historico = HistoricoConsumo.fromCompras(compras);

    expect(historico.vazio, isFalse);
    expect(historico.resumo.totalGasto, const Money.fromCentavos(1500));
    expect(historico.resumo.quantidadeCompras, 2);
  });

  test('HistoricoConsumo vazio zera o resumo', () {
    final historico = HistoricoConsumo.fromCompras(const []);

    expect(historico.vazio, isTrue);
    expect(historico.resumo.quantidadeCompras, 0);
    expect(historico.resumo.produtoFavorito, isNull);
  });

  test('DadosCadastrais sinaliza ausência de dependentes', () {
    const dados = DadosCadastrais(
      responsavel: Responsavel(id: 'u1', nome: 'Maria'),
      dependentes: [],
    );

    expect(dados.semDependentes, isTrue);

    final comFilho = DadosCadastrais(
      responsavel: dados.responsavel,
      dependentes: [
        const Dependente(
          id: 'a1',
          nome: 'Lucas',
          instituicao: 'E.M. Girassol',
          anoTurma: '3º ano',
          ativo: true,
          saldo: Money.zero,
          meta: Money.zero,
          limiteSaldoBaixo: Money.zero,
        ),
      ],
    );

    expect(comFilho.semDependentes, isFalse);
  });
}

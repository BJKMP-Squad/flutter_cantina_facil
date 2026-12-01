import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/data/dto/compra_dto.dart';
import 'package:flutter_cantina_facil/features/responsavel/data/dto/dependente_dto.dart';
import 'package:flutter_cantina_facil/features/responsavel/data/dto/historico_dto.dart';
import 'package:flutter_cantina_facil/features/responsavel/data/dto/produto_opcao_dto.dart';
import 'package:flutter_cantina_facil/features/responsavel/data/dto/responsavel_dto.dart';
import 'package:flutter_cantina_facil/features/responsavel/data/mappers/dto_mappers.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/money.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/status_dependente.dart';

import 'fixtures/fixtures.dart';

void main() {
  group('ResponsavelDto', () {
    test('interpreta todos os campos do perfil', () {
      final dto = ResponsavelDto.fromMap(lerListaFixture('perfil.json').single);

      expect(dto.id, '11111111-1111-1111-1111-111111111111');
      expect(dto.nome, 'Maria Silva');
      expect(dto.email, 'maria@exemplo.com');
      expect(dto.cpf, '12345678901');
      expect(dto.celular, '11912345678');
      expect(dto.nomeContatoAlternativo, 'José Silva');
      expect(dto.celularContatoAlternativo, '11987654321');
      expect(dto.logradouro, 'Rua das Flores');
      expect(dto.numero, '120');
      expect(dto.bairro, 'Centro');
      expect(dto.cep, '01001000');
      expect(dto.cidade, 'São Paulo');
      expect(dto.estado, 'SP');
      expect(dto.complemento, 'Apto 42');
      expect(dto.criadoEm?.toUtc(), DateTime.utc(2025, 2, 1, 12));
    });

    test('aceita campos opcionais nulos', () {
      final dto = ResponsavelDto.fromMap({
        'id': 'u1',
        'nome': 'Ana',
        'email': null,
        'cpf': null,
        'celular': null,
        'nome_contato_alternativo': null,
        'celular_contato_alternativo': null,
        'endereco': null,
        'num_end': null,
        'bairro': null,
        'cep': null,
        'cidade': null,
        'estado': null,
        'complemento': null,
        'criado_em': null,
      });

      expect(dto.email, isNull);
      expect(dto.criadoEm, isNull);
    });

    test('mapeia para o domínio com endereço', () {
      final responsavel = responsavelFromDto(
        ResponsavelDto.fromMap(lerListaFixture('perfil.json').single),
      );

      expect(responsavel.nome, 'Maria Silva');
      expect(responsavel.primeiroNome, 'Maria');
      expect(responsavel.endereco?.logradouro, 'Rua das Flores');
      expect(responsavel.endereco?.numero, '120');
      expect(responsavel.endereco?.cep, '01001000');
      expect(responsavel.endereco?.estado, 'SP');
    });

    test('endereço fica nulo quando todos os campos vêm vazios', () {
      final responsavel = responsavelFromDto(
        ResponsavelDto.fromMap({'id': 'u1', 'nome': 'Ana', 'endereco': '  '}),
      );

      expect(responsavel.endereco, isNull);
    });
  });

  group('DependenteDto', () {
    test('interpreta valores numéricos e textuais', () {
      final dtos = lerListaFixture('dependentes.json')
          .map(DependenteDto.fromMap)
          .toList();

      final lucas = dependenteFromDto(dtos[0]);
      expect(lucas.nome, 'Lucas Silva');
      expect(lucas.instituicao, 'E.M. Girassol');
      expect(lucas.anoTurma, '3º ano');
      expect(lucas.ativo, isTrue);
      expect(lucas.saldo, const Money.fromCentavos(2850));
      expect(lucas.meta, const Money.fromCentavos(5000));
      expect(lucas.limiteSaldoBaixo, const Money.fromCentavos(1000));
      expect(lucas.status, StatusDependente.ativo);

      final sofia = dependenteFromDto(dtos[1]);
      expect(sofia.ativo, isFalse);
      expect(sofia.saldo, Money.zero);
      expect(sofia.meta, const Money.fromCentavos(5000));
      expect(sofia.status, StatusDependente.inativo);
    });

    test('campos ausentes viram defaults seguros', () {
      final dependente = dependenteFromDto(
        DependenteDto.fromMap({'id_aluno': 'a1', 'nome_aluno': 'Ana'}),
      );

      expect(dependente.instituicao, '');
      expect(dependente.anoTurma, '');
      expect(dependente.ativo, isFalse);
      expect(dependente.saldo, Money.zero);
    });
  });

  group('ProdutoOpcaoDto', () {
    test('mapeia id, nome e emoji', () {
      final produtos = lerListaFixture('produtos.json')
          .map(ProdutoOpcaoDto.fromMap)
          .map(produtoOpcaoFromDto)
          .toList();

      expect(produtos[0].nome, 'Cupcake de Chocolate');
      expect(produtos[0].emoji, '🧁');
      expect(produtos[1].emoji, isNull);
    });
  });

  group('HistoricoDto', () {
    test('interpreta o JSON de histórico com itens', () {
      final historico = historicoFromDto(
        HistoricoDto.fromMap(lerMapaFixture('historico.json')),
      );

      expect(historico.length, 2);
      expect(historico[0].id, 'eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee');
      expect(historico[0].alunoNome, 'Lucas Silva');
      expect(historico[0].instituicao, 'E.M. Girassol');
      expect(historico[0].total, const Money.fromCentavos(1350));
      expect(historico[0].dataHora.toUtc(), DateTime.utc(2026, 11, 30, 17, 5));
      expect(historico[0].itens.single.produtoNome, 'Cupcake de Chocolate');
      expect(historico[0].itens.single.emoji, '🧁');
      expect(historico[0].itens.single.quantidade, 2);
      expect(
        historico[0].itens.single.precoUnitario,
        const Money.fromCentavos(675),
      );
      expect(historico[0].itens.single.total, const Money.fromCentavos(1350));
    });

    test('histórico vazio não define compras', () {
      final historico = historicoFromDto(
        HistoricoDto.fromMap(lerMapaFixture('historico_vazio.json')),
      );

      expect(historico, isEmpty);
    });

    test('dto de compra aceita itens ausentes', () {
      final compra = compraFromDto(
        CompraDto.fromMap({
          'id_venda': 'v1',
          'data': '2026-11-30T17:05:00Z',
          'id_aluno': 'a1',
          'nome_aluno': 'Lucas',
          'unidade': 'E.M. Girassol',
          'total': '13.50',
          'itens': null,
        }),
      );

      expect(compra.total, const Money.fromCentavos(1350));
      expect(compra.itens, isEmpty);
    });
  });
}

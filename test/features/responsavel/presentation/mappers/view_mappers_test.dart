import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/core/formatters/date_formatter.dart';
import 'package:flutter_cantina_facil/core/ui/models/status_badge_data.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/compra.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/dependente.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/endereco.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/item_compra.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/produto_opcao.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/responsavel.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/resumo_consumo.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/money.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/status_dependente.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/mappers/view_mappers.dart';

Dependente _dependente({
  String id = 'a1',
  String nome = 'Lucas Silva',
  bool ativo = true,
  int saldo = 2850,
  int meta = 5000,
  int limite = 1000,
}) {
  return Dependente(
    id: id,
    nome: nome,
    instituicao: 'E.M. Girassol',
    anoTurma: '3º ano',
    ativo: ativo,
    saldo: Money.fromCentavos(saldo),
    meta: Money.fromCentavos(meta),
    limiteSaldoBaixo: Money.fromCentavos(limite),
  );
}

Responsavel _responsavel({
  String? celular = '11912345678',
  String? cpf = '12345678901',
  DateTime? clienteDesde,
}) {
  return Responsavel(
    id: 'u1',
    nome: 'Maria Silva',
    email: 'maria@exemplo.com',
    cpf: cpf,
    celular: celular,
    clienteDesde: clienteDesde,
    endereco: const Endereco(logradouro: 'Rua das Flores'),
  );
}

void main() {
  setUpAll(initializeLocaleData);

  group('statusBadgeFrom', () {
    test('traduz os três status em texto e tom', () {
      expect(statusBadgeFrom(StatusDependente.ativo).label, 'Ativo');
      expect(statusBadgeFrom(StatusDependente.ativo).tone, StatusTone.ativo);
      expect(statusBadgeFrom(StatusDependente.saldoBaixo).label, 'Saldo baixo');
      expect(
        statusBadgeFrom(StatusDependente.saldoBaixo).tone,
        StatusTone.saldoBaixo,
      );
      expect(statusBadgeFrom(StatusDependente.inativo).label, 'Inativo');
      expect(
        statusBadgeFrom(StatusDependente.inativo).tone,
        StatusTone.inativo,
      );
    });
  });

  group('childSelectorItemsFrom', () {
    test('marca apenas o filho selecionado e formata o saldo', () {
      final items = childSelectorItemsFrom([
        _dependente(id: 'a1'),
        _dependente(id: 'a2', nome: 'Sofia'),
      ], selecionadoId: 'a2');

      expect(items[0].selecionado, isFalse);
      expect(items[1].selecionado, isTrue);
      expect(items[0].saldoFormatado, 'R\$ 28,50');
      expect(items[1].status.label, 'Ativo');
    });

    test('sem seleção todos ficam desmarcados', () {
      final items = childSelectorItemsFrom([_dependente()]);
      expect(items.single.selecionado, isFalse);
    });
  });

  group('childCardFrom', () {
    test('usa saldo, meta, progresso e status do domínio', () {
      final card = childCardFrom(_dependente());

      expect(card.nome, 'Lucas Silva');
      expect(card.instituicao, 'E.M. Girassol');
      expect(card.anoTurma, '3º ano');
      expect(card.saldoFormatado, 'R\$ 28,50');
      expect(card.metaFormatada, 'R\$ 50,00');
      expect(card.progresso, closeTo(0.57, 0.001));
      expect(card.saldoBaixo, isFalse);
    });

    test('saldo baixo aparece apenas para aluno ativo', () {
      expect(childCardFrom(_dependente(saldo: 500)).saldoBaixo, isTrue);
      expect(
        childCardFrom(_dependente(ativo: false, saldo: 500)).saldoBaixo,
        isFalse,
      );
    });
  });

  group('responsavelSummaryFrom', () {
    test('formata telefone de 11 dígitos', () {
      final resumo = responsavelSummaryFrom(_responsavel());
      expect(resumo.telefone, '(11) 91234-5678');
    });

    test('formata telefone fixo de 10 dígitos', () {
      final resumo = responsavelSummaryFrom(
        _responsavel(celular: '1134567890'),
      );
      expect(resumo.telefone, '(11) 3456-7890');
    });

    test('sem telefone usa o placeholder', () {
      final resumo = responsavelSummaryFrom(_responsavel(celular: null));
      expect(resumo.telefone, 'Não informado');
    });

    test('cliente desde em mês por extenso', () {
      final resumo = responsavelSummaryFrom(
        _responsavel(clienteDesde: DateTime(2025, 2, 1)),
      );
      expect(resumo.clienteDesde, 'Cliente desde fevereiro de 2025');
    });

    test('cliente desde nulo não inventa texto', () {
      expect(responsavelSummaryFrom(_responsavel()).clienteDesde, isNull);
    });
  });

  group('consumoResumoFrom', () {
    test('formata total, contagem e favorito', () {
      const resumo = ResumoConsumo(
        totalGasto: Money.fromCentavos(1750),
        quantidadeCompras: 2,
        produtoFavorito: 'Cupcake',
      );

      final data = consumoResumoFrom(resumo);

      expect(data.totalGastoFormatado, 'R\$ 17,50');
      expect(data.contagemCompras, '2 compras');
      expect(data.produtoFavorito, 'Cupcake');
      expect(data.vazio, isFalse);
    });

    test('sem consumo usa contagem zero e favorito neutro', () {
      const resumo = ResumoConsumo(
        totalGasto: Money.zero,
        quantidadeCompras: 0,
        produtoFavorito: null,
      );

      final data = consumoResumoFrom(resumo);

      expect(data.contagemCompras, '0 compras');
      expect(data.vazio, isTrue);
      expect(data.produtoFavoritoExibido, 'Sem consumo');
    });
  });

  group('purchaseCardsFrom', () {
    test('cria uma linha por item e formata data e valor', () {
      final compra = Compra(
        id: 'v1',
        dataHora: DateTime(2026, 11, 30, 14, 5),
        alunoId: 'a1',
        alunoNome: 'Lucas Silva',
        instituicao: 'E.M. Girassol',
        total: const Money.fromCentavos(1350),
        itens: const [
          ItemCompra(
            produtoNome: 'Cupcake',
            emoji: '🧁',
            quantidade: 2,
            precoUnitario: Money.fromCentavos(675),
            total: Money.fromCentavos(1350),
          ),
        ],
      );

      final cards = purchaseCardsFrom([compra]);

      expect(cards, hasLength(1));
      expect(cards.single.produto, 'Cupcake');
      expect(cards.single.emoji, '🧁');
      expect(cards.single.aluno, 'Lucas Silva');
      expect(cards.single.dataFormatada, '30/11/2026 às 14:05');
      expect(cards.single.quantidade, 2);
      expect(cards.single.valorFormatado, 'R\$ 13,50');
    });

    test('compra sem itens continua visível com o total', () {
      final compra = Compra(
        id: 'v1',
        dataHora: DateTime(2026, 11, 30),
        alunoId: 'a1',
        alunoNome: 'Lucas',
        instituicao: 'E.M. Girassol',
        total: const Money.fromCentavos(400),
      );

      final cards = purchaseCardsFrom([compra]);

      expect(cards.single.produto, 'Compra');
      expect(cards.single.valorFormatado, 'R\$ 4,00');
    });
  });

  group('opções e campos somente leitura', () {
    test('filterOptionsFrom preserva id e nome', () {
      final opcoes = filterOptionsFrom(const [
        ProdutoOpcao(id: 'p1', nome: 'Cupcake'),
      ]);

      expect(opcoes.single.id, 'p1');
      expect(opcoes.single.label, 'Cupcake');
    });

    test('CPF é mascarado mantendo os dois últimos dígitos', () {
      expect(cpfFieldFrom(_responsavel()).value, '***.***.***-01');
    });

    test('CPF inválido é exibido como veio', () {
      expect(cpfFieldFrom(_responsavel(cpf: '123')).value, '123');
    });

    test('e-mail nulo é campo vazio com placeholder', () {
      final responsavel = Responsavel(id: 'u1', nome: 'Ana');
      final campo = emailFieldFrom(responsavel);

      expect(campo.isEmpty, isTrue);
      expect(campo.displayValue, 'Não informado');
    });

    test('cliente desde vira campo somente leitura', () {
      final campo = clienteDesdeFieldFrom(
        _responsavel(clienteDesde: DateTime(2025, 2, 1)),
      );

      expect(campo.label, 'Cliente desde');
      expect(campo.value, 'fevereiro de 2025');
    });
  });
}

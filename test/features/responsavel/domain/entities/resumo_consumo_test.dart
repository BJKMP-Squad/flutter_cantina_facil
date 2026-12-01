import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/entities/compra.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/item_compra.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/resumo_consumo.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/money.dart';

ItemCompra _item({
  required String nome,
  required int quantidade,
  required int total,
  String? emoji,
}) {
  return ItemCompra(
    produtoNome: nome,
    emoji: emoji,
    quantidade: quantidade,
    precoUnitario: Money.fromCentavos(total ~/ quantidade),
    total: Money.fromCentavos(total),
  );
}

Compra _compra({
  required String id,
  required int total,
  List<ItemCompra> itens = const [],
}) {
  return Compra(
    id: id,
    dataHora: DateTime(2026, 11, 30),
    alunoId: 'a1',
    alunoNome: 'Lucas',
    instituicao: 'E.M. Girassol',
    total: Money.fromCentavos(total),
    itens: itens,
  );
}

void main() {
  group('ResumoConsumo.fromCompras', () {
    test('lista vazia zera tudo', () {
      final resumo = ResumoConsumo.fromCompras(const []);

      expect(resumo.totalGasto, Money.zero);
      expect(resumo.quantidadeCompras, 0);
      expect(resumo.produtoFavorito, isNull);
      expect(resumo.contagemExibida, '0 compras');
    });

    test('soma os totais e conta as compras', () {
      final resumo = ResumoConsumo.fromCompras([
        _compra(id: 'v1', total: 1350),
        _compra(id: 'v2', total: 650),
      ]);

      expect(resumo.totalGasto.centavos, 2000);
      expect(resumo.quantidadeCompras, 2);
      expect(resumo.contagemExibida, '2 compras');
    });

    test('usa singular com uma compra', () {
      final resumo = ResumoConsumo.fromCompras([_compra(id: 'v1', total: 650)]);
      expect(resumo.contagemExibida, '1 compra');
    });

    test('produto favorito é o de maior quantidade somada', () {
      final resumo = ResumoConsumo.fromCompras([
        _compra(
          id: 'v1',
          total: 1000,
          itens: [
            _item(nome: 'Cupcake', quantidade: 2, total: 800),
            _item(nome: 'Suco', quantidade: 1, total: 200),
          ],
        ),
        _compra(
          id: 'v2',
          total: 700,
          itens: [
            _item(nome: 'Suco', quantidade: 2, total: 200),
            _item(nome: 'Bolo', quantidade: 1, total: 500),
          ],
        ),
      ]);

      expect(resumo.produtoFavorito, 'Suco');
    });

    test('empate em quantidade desempata pelo maior valor', () {
      final resumo = ResumoConsumo.fromCompras([
        _compra(
          id: 'v1',
          total: 1000,
          itens: [
            _item(nome: 'Cupcake', quantidade: 2, total: 400),
            _item(nome: 'Bolo', quantidade: 2, total: 600),
          ],
        ),
      ]);

      expect(resumo.produtoFavorito, 'Bolo');
    });

    test('empate total mantém o primeiro encontrado', () {
      final resumo = ResumoConsumo.fromCompras([
        _compra(
          id: 'v1',
          total: 1000,
          itens: [
            _item(nome: 'Cupcake', quantidade: 2, total: 500),
            _item(nome: 'Bolo', quantidade: 2, total: 500),
          ],
        ),
      ]);

      expect(resumo.produtoFavorito, 'Cupcake');
    });

    test('compras sem itens não definem favorito', () {
      final resumo = ResumoConsumo.fromCompras([
        _compra(id: 'v1', total: 500),
        _compra(id: 'v2', total: 500),
      ]);

      expect(resumo.produtoFavorito, isNull);
      expect(resumo.totalGasto.centavos, 1000);
      expect(resumo.quantidadeCompras, 2);
    });
  });
}

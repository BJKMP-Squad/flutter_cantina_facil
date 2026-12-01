import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/entities/produto_opcao.dart';

void main() {
  test('representa um produto do histórico', () {
    const produto = ProdutoOpcao(id: 'p1', nome: 'Cupcake', emoji: '🧁');

    expect(produto.id, 'p1');
    expect(produto.nome, 'Cupcake');
    expect(produto.emoji, '🧁');
  });

  test('emoji é opcional', () {
    const produto = ProdutoOpcao(id: 'p1', nome: 'Cupcake');
    expect(produto.emoji, isNull);
  });
}

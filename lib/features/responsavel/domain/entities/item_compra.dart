import '../value_objects/money.dart';

/// Linha de uma venda, já com o nome do produto resolvido.
///
/// O payload da RPC não expõe `id_produto` nos itens (só o filtro usa o id),
/// então o domínio se ancora no nome, que é o que a UI exibe.
class ItemCompra {
  const ItemCompra({
    required this.produtoNome,
    required this.quantidade,
    required this.precoUnitario,
    required this.total,
    this.emoji,
  });

  final String produtoNome;
  final String? emoji;
  final int quantidade;
  final Money precoUnitario;
  final Money total;
}

/// Produto que pode aparecer no filtro do histórico.
class ProdutoOpcao {
  const ProdutoOpcao({required this.id, required this.nome, this.emoji});

  final String id;
  final String nome;
  final String? emoji;
}

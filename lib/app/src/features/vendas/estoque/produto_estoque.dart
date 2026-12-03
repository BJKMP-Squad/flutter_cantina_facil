class ProdutoEstoque {
  final String codigo;
  final String nome;
  final double quantidade;
  final String unidadeMedida; // ex.: "UN", "KG", "L"
  final double? preco;

  const ProdutoEstoque({
    required this.codigo,
    required this.nome,
    required this.quantidade,
    required this.unidadeMedida,
    this.preco,
  });
}

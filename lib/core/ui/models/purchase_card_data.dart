/// Compra já formatada para exibição em card/lista.
class PurchaseCardData {
  const PurchaseCardData({
    required this.produto,
    required this.aluno,
    required this.dataFormatada,
    required this.quantidade,
    required this.valorFormatado,
    this.emoji,
    this.instituicao,
  });

  final String produto;
  final String? emoji;
  final String aluno;
  final String? instituicao;
  final String dataFormatada;
  final int quantidade;
  final String valorFormatado;
}

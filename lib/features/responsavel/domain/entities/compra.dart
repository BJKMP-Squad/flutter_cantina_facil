import '../value_objects/money.dart';
import 'item_compra.dart';

/// Venda concluída, como o responsável a enxerga (somente leitura).
class Compra {
  const Compra({
    required this.id,
    required this.dataHora,
    required this.alunoId,
    required this.alunoNome,
    required this.instituicao,
    required this.total,
    this.itens = const [],
  });

  final String id;

  /// Já convertida para o fuso local na camada de dados.
  final DateTime dataHora;
  final String alunoId;
  final String alunoNome;
  final String instituicao;
  final Money total;
  final List<ItemCompra> itens;
}

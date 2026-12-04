import 'produto_estoque.dart';

/// Contrato de consulta de estoque.
/// Implemente usando o serviço/API/banco que o app já utiliza.
abstract class EstoqueRepository {
  /// [unidadeId] é o id da unidade selecionada (pode ser null).
  Future<List<ProdutoEstoque>> listar({String? unidadeId});
}

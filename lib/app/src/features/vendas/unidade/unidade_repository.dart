import 'unidade.dart';

/// Contrato de acesso às unidades cadastradas.
/// Implemente usando o cadastro/serviço de unidades que o app já possui.
abstract class UnidadeRepository {
  Future<List<Unidade>> listar();
}

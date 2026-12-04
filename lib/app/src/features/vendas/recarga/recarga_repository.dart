import 'aluno_carteira.dart';

/// Contrato da recarga de carteira.
/// Implemente chamando o serviço real que credita o saldo do aluno.
abstract class RecargaRepository {
  Future<List<AlunoCarteira>> listarAlunos();

  /// Deve lançar uma exceção se a recarga falhar.
  Future<void> recarregar({required String alunoId, required double valor});
}

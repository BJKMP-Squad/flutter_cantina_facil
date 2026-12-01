import '../../domain/entities/atualizar_perfil_input.dart';

/// Contrato cru com o backend. Devolve os mapas do PostgREST; a conversão para
/// domínio fica nos mappers e no repositório.
abstract interface class ResponsavelDataSource {
  Future<List<Map<String, dynamic>>> obterPerfil();

  Future<List<Map<String, dynamic>>> listarDependentes();

  Future<List<Map<String, dynamic>>> consultarDependente(String alunoId);

  Future<List<Map<String, dynamic>>> listarProdutos();

  Future<Map<String, dynamic>> listarHistorico({
    required String alunoId,
    DateTime? dataInicio,
    DateTime? dataFim,
    String? produtoId,
    int? limite,
  });

  Future<List<Map<String, dynamic>>> atualizarPerfil(
    AtualizarPerfilInput input,
  );

  Future<List<Map<String, dynamic>>> atualizarDependente({
    required String alunoId,
    required String nome,
    required String serie,
  });
}

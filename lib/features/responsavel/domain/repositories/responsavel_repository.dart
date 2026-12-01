import '../entities/atualizar_perfil_input.dart';
import '../entities/compra.dart';
import '../entities/dependente.dart';
import '../entities/produto_opcao.dart';
import '../entities/responsavel.dart';

/// Contrato do responsável autenticado.
///
/// Toda leitura é escopada por `auth.uid()` nas RPCs; a implementação
/// (`data/`) traduz erros de infraestrutura em `Failure` e devolve entidades de
/// domínio. Lista vazia é sucesso, nunca erro.
abstract interface class ResponsavelRepository {
  Future<Responsavel> obterPerfil();

  Future<List<Dependente>> listarDependentes();

  Future<Dependente> consultarDependente(String alunoId);

  Future<List<ProdutoOpcao>> listarProdutosDosDependentes();

  Future<List<Compra>> listarHistorico({
    required String alunoId,
    DateTime? dataInicio,
    DateTime? dataFim,
    String? produtoId,
    int? limite,
  });

  Future<Responsavel> atualizarPerfil(AtualizarPerfilInput input);

  Future<Dependente> atualizarDependente({
    required String alunoId,
    required String nome,
    required String serie,
  });
}

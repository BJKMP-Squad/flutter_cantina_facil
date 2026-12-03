import 'package:flutter_cantina_facil/app/src/features/vendas/estoque/estoque_repository.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/estoque/produto_estoque.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/historico_vendas/historico_vendas_repository.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/historico_vendas/venda_historico.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/recarga/aluno_carteira.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/recarga/recarga_repository.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/unidade/unidade.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/unidade/unidade_repository.dart';

/// Repositórios provisórios: NÃO devolvem dados falsos. Enquanto o serviço
/// real não for ligado, cada tela mostra "Não foi possível carregar os dados".
/// Substitua cada um pela implementação real (ex.: HistoricoVendasRepositoryImpl).

class HistoricoVendasPendente implements HistoricoVendasRepository {
  const HistoricoVendasPendente();

  @override
  Future<List<VendaHistorico>> listar() =>
      Future.error(UnimplementedError('Histórico de vendas não integrado'));
}

class UnidadePendente implements UnidadeRepository {
  const UnidadePendente();

  @override
  Future<List<Unidade>> listar() =>
      Future.error(UnimplementedError('Unidades não integradas'));
}

class RecargaPendente implements RecargaRepository {
  const RecargaPendente();

  @override
  Future<List<AlunoCarteira>> listarAlunos() =>
      Future.error(UnimplementedError('Recarga não integrada'));

  @override
  Future<void> recarregar({required String alunoId, required double valor}) =>
      Future.error(UnimplementedError('Recarga não integrada'));
}

class EstoquePendente implements EstoqueRepository {
  const EstoquePendente();

  @override
  Future<List<ProdutoEstoque>> listar({String? unidadeId}) =>
      Future.error(UnimplementedError('Estoque não integrado'));
}
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/produto_opcao.dart';
import '../../domain/value_objects/historico_filtros.dart';
import '../view_models/historico_consumo.dart';
import 'dependentes_provider.dart';
import 'responsavel_repository_provider.dart';
import 'retry_policy.dart';

part 'historico_providers.g.dart';

/// Filtros aplicados ao histórico. Estado síncrono, sem efeito colateral.
@Riverpod(keepAlive: true, name: 'historicoFiltrosProvider')
class HistoricoFiltrosController extends _$HistoricoFiltrosController {
  @override
  HistoricoFiltros build() => HistoricoFiltros();

  void selecionarAluno(String? alunoId) {
    state = state.copyWith(alunoId: alunoId);
  }

  void selecionarPeriodo(DateTime? dataInicio, DateTime? dataFim) {
    state = state.copyWith(dataInicio: dataInicio, dataFim: dataFim);
  }

  void selecionarProduto(String? produtoId) {
    state = state.copyWith(produtoId: produtoId);
  }

  void limpar() => state = state.limpar();
}

/// Produtos já comprados pelos filhos, usados no filtro do histórico.
@Riverpod(keepAlive: true, retry: retryOnNetwork)
Future<List<ProdutoOpcao>> produtosDisponiveis(Ref ref) =>
    ref.watch(responsavelRepositoryProvider).listarProdutosDosDependentes();

/// Histórico já ordenado + resumo recalculado no app.
///
/// "Todos os filhos" consulta cada aluno e mescla no app, porque a RPC exige
/// `p_id_aluno`; o resumo e a ordenação saem de uma única lista.
@Riverpod(keepAlive: true, retry: retryOnNetwork)
Future<HistoricoConsumo> historico(Ref ref) async {
  final filtros = ref.watch(historicoFiltrosProvider);
  final repositorio = ref.watch(responsavelRepositoryProvider);

  final alunos = filtros.alunoId != null
      ? [filtros.alunoId!]
      : (await ref.watch(dependentesProvider.future))
            .map((dependente) => dependente.id)
            .toList();

  final listas = await Future.wait([
    for (final alunoId in alunos)
      repositorio.listarHistorico(
        alunoId: alunoId,
        dataInicio: filtros.dataInicio,
        dataFim: filtros.dataFim,
        produtoId: filtros.produtoId,
      ),
  ]);

  final compras = listas.expand((lista) => lista).toList()
    ..sort((a, b) => b.dataHora.compareTo(a.dataHora));
  return HistoricoConsumo.fromCompras(compras);
}

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/compra.dart';
import 'dependentes_provider.dart';
import 'responsavel_repository_provider.dart';
import 'retry_policy.dart';

part 'compras_recentes_provider.g.dart';

/// Quantidade de compras exibida na Home.
const int comprasRecentesLimite = 3;

/// Compras recentes do filho selecionado.
@Riverpod(keepAlive: true, retry: retryOnNetwork)
Future<List<Compra>> comprasRecentes(Ref ref) async {
  final alunoId = ref.watch(filhoSelecionadoProvider);
  if (alunoId == null) return const [];

  return ref
      .watch(responsavelRepositoryProvider)
      .listarHistorico(alunoId: alunoId, limite: comprasRecentesLimite);
}

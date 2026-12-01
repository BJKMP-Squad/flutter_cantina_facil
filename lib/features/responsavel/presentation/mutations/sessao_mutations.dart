import 'package:flutter_riverpod/experimental/mutation.dart';

import '../../../../core/session/sessao_provider.dart';
import '../providers/compras_recentes_provider.dart';
import '../providers/dados_cadastrais_provider.dart';
import '../providers/dependentes_provider.dart';
import '../providers/historico_providers.dart';

/// Saída do responsável (encerra a sessão do Supabase).
final sairMutation = Mutation<void>(label: 'sair');

/// Encerra a sessão e limpa os dados em memória.
Future<void> sair(MutationTarget target) async {
  final container = target.container;
  final sessao = container.read(sessaoProvider);

  try {
    await sairMutation.run(target, (tsx) async {
      await sessao.sair();
    });
  } catch (_) {
    // O erro fica em `MutationError`; a limpeza local acontece de qualquer forma.
  } finally {
    container.invalidate(dependentesProvider);
    container.invalidate(dadosCadastraisProvider);
    container.invalidate(produtosDisponiveisProvider);
    container.invalidate(historicoProvider);
    container.invalidate(comprasRecentesProvider);
    container.read(historicoFiltrosProvider.notifier).limpar();
  }
}

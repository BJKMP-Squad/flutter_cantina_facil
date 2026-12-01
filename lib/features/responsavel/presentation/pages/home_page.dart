import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/ui/app_error_state.dart';
import '../../../../core/ui/app_help_link.dart';
import '../../../../core/ui/app_loading_state.dart';
import '../mappers/view_mappers.dart';
import '../mutations/sessao_mutations.dart';
import '../providers/compras_recentes_provider.dart';
import '../providers/dados_cadastrais_provider.dart';
import '../providers/dependentes_provider.dart';
import '../providers/historico_providers.dart';
import '../widgets/home_conteudo.dart';
import '../../domain/entities/dependente.dart';

/// Home do responsável: filhos, saldo, alerta e compras recentes.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dadosAsync = ref.watch(dadosCadastraisProvider);
    final selecionadoId = ref.watch(filhoSelecionadoProvider);
    final comprasAsync = ref.watch(comprasRecentesProvider);

    return SafeArea(
      child: dadosAsync.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(AppSpacing.screen),
          child: AppLoadingState(message: 'Carregando seus dados...'),
        ),
        error: (erro, _) => Padding(
          padding: const EdgeInsets.all(AppSpacing.screen),
          child: AppErrorState(
            failure: failureFrom(erro),
            onRetry: () {
              ref.invalidate(dependentesProvider);
              ref.invalidate(dadosCadastraisProvider);
            },
          ),
        ),
        data: (dados) {
          final selecionado = _dependenteSelecionado(
            dados.dependentes,
            selecionadoId,
          );
          final primeiroNome = dados.responsavel.primeiroNome;

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screen,
              AppSpacing.screen,
              AppSpacing.screen,
              AppSpacing.section,
            ),
            child: HomeConteudo(
              saudacao: primeiroNome.isEmpty ? 'Olá!' : 'Olá, $primeiroNome!',
              responsavel: responsavelSummaryFrom(dados.responsavel),
              filhos: childSelectorItemsFrom(
                dados.dependentes,
                selecionadoId: selecionado?.id,
              ),
              onFilhoSelecionado: (id) =>
                  ref.read(filhoSelecionadoProvider.notifier).selecionar(id),
              filho: selecionado == null ? null : childCardFrom(selecionado),
              compras: purchaseCardsFrom(comprasAsync.value ?? const []),
              carregandoCompras: comprasAsync.isLoading,
              erroCompras: comprasAsync.error == null
                  ? null
                  : failureFrom(comprasAsync.error!),
              onVerHistorico: () {
                ref
                    .read(historicoFiltrosProvider.notifier)
                    .selecionarAluno(selecionado?.id);
                context.go('/historico');
              },
              onTentarNovamente: () => ref.invalidate(comprasRecentesProvider),
              onLogout: () => sair(ref),
              onAjuda: () => mostrarAjudaPadrao(context),
            ),
          );
        },
      ),
    );
  }
}

Dependente? _dependenteSelecionado(List<Dependente> dependentes, String? id) {
  if (dependentes.isEmpty) return null;
  for (final dependente in dependentes) {
    if (dependente.id == id) return dependente;
  }
  return dependentes.first;
}

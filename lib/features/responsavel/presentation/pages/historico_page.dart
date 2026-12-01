import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/formatters/date_formatter.dart';
import '../../../../core/ui/app_brand_header.dart';
import '../../../../core/ui/app_error_state.dart';
import '../../../../core/ui/app_filter_panel.dart';
import '../../../../core/ui/app_help_link.dart';
import '../../../../core/ui/app_loading_state.dart';
import '../../../../core/ui/app_purchase_list.dart';
import '../../../../core/ui/app_section_header.dart';
import '../../../../core/ui/models/filter_option.dart';
import '../../domain/value_objects/historico_filtros.dart';
import '../mappers/view_mappers.dart';
import '../mutations/sessao_mutations.dart';
import '../providers/dependentes_provider.dart';
import '../providers/historico_providers.dart';
import '../widgets/historico_seletor_filhos.dart';
import '../widgets/resumo_consumo_card.dart';

/// Histórico de compras do responsável, somente leitura.
class HistoricoPage extends ConsumerWidget {
  const HistoricoPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final dependentesAsync = ref.watch(dependentesProvider);
    final filtros = ref.watch(historicoFiltrosProvider);
    final historicoAsync = ref.watch(historicoProvider);
    final produtosAsync = ref.watch(produtosDisponiveisProvider);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screen,
          AppSpacing.screen,
          AppSpacing.screen,
          AppSpacing.section,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppBrandHeader(onLogout: () => sair(ref)),
            const SizedBox(height: AppSpacing.section),
            Text('Histórico de compras', style: theme.textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.section),
            dependentesAsync.when(
              loading: () =>
                  const AppLoadingState(message: 'Carregando dependentes...'),
              error: (erro, _) => AppErrorState(
                failure: failureFrom(erro),
                onRetry: () {
                  ref.invalidate(dependentesProvider);
                  ref.invalidate(historicoProvider);
                },
              ),
              data: (dependentes) => HistoricoSeletorFilhos(
                dependentes: dependentes,
                selecionadoId: filtros.alunoId,
                onSelected: (id) => ref
                    .read(historicoFiltrosProvider.notifier)
                    .selecionarAluno(id),
              ),
            ),
            const SizedBox(height: AppSpacing.section),
            AppFilterPanel(
              periodoLabel: _periodoLabel(filtros),
              produtos: [
                const FilterOption(id: '', label: 'Todos os produtos'),
                ...filterOptionsFrom(produtosAsync.value ?? const []),
              ],
              produtoSelecionadoId: filtros.produtoId ?? '',
              onPeriodoPressed: () => _selecionarPeriodo(context, ref),
              onProdutoChanged: (id) => ref
                  .read(historicoFiltrosProvider.notifier)
                  .selecionarProduto(id.isEmpty ? null : id),
              onLimpar: () =>
                  ref.read(historicoFiltrosProvider.notifier).limpar(),
            ),
            if (produtosAsync.hasError) ...[
              const SizedBox(height: AppSpacing.sm),
              _ErroProdutos(
                aoTentarNovamente: () =>
                    ref.invalidate(produtosDisponiveisProvider),
              ),
            ],
            const SizedBox(height: AppSpacing.section),
            historicoAsync.when(
              loading: () =>
                  const AppLoadingState(message: 'Carregando histórico...'),
              error: (erro, _) => AppErrorState(
                failure: failureFrom(erro),
                onRetry: () {
                  ref.invalidate(dependentesProvider);
                  ref.invalidate(historicoProvider);
                },
              ),
              data: (historico) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ResumoConsumoCard(data: consumoResumoFrom(historico.resumo)),
                  const SizedBox(height: AppSpacing.section),
                  AppSectionHeader(title: historico.resumo.contagemExibida),
                  const SizedBox(height: AppSpacing.inline),
                  AppPurchaseList(
                    items: purchaseCardsFrom(historico.compras),
                    emptyTitle: 'Nenhuma compra',
                    emptyMessage:
                        'Não há compras para os filtros selecionados.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.section),
            AppHelpLink(onPressed: () => mostrarAjudaPadrao(context)),
          ],
        ),
      ),
    );
  }
}

Future<void> _selecionarPeriodo(BuildContext context, WidgetRef ref) async {
  final filtros = ref.read(historicoFiltrosProvider);
  final agora = DateTime.now();
  final inicial = filtros.periodoCompleto
      ? DateTimeRange(start: filtros.dataInicio!, end: filtros.dataFim!)
      : null;

  final periodo = await showDateRangePicker(
    context: context,
    firstDate: DateTime(2020),
    lastDate: DateTime(agora.year + 1, 12, 31),
    initialDateRange: inicial,
    helpText: 'Período do histórico',
    saveText: 'Aplicar',
    cancelText: 'Cancelar',
  );

  if (periodo != null && context.mounted) {
    ref
        .read(historicoFiltrosProvider.notifier)
        .selecionarPeriodo(periodo.start, periodo.end);
  }
}

String _periodoLabel(HistoricoFiltros filtros) {
  if (!filtros.periodoCompleto) return 'Todo o período';
  return '${formatDate(filtros.dataInicio!)} a ${formatDate(filtros.dataFim!)}';
}

class _ErroProdutos extends StatelessWidget {
  const _ErroProdutos({required this.aoTentarNovamente});

  final VoidCallback aoTentarNovamente;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      children: [
        Icon(Icons.error_outline, size: 18, color: colors.error),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Text(
            'Não foi possível carregar os produtos.',
            style: theme.textTheme.bodySmall?.copyWith(color: colors.error),
          ),
        ),
        TextButton(
          onPressed: aoTentarNovamente,
          child: const Text('Tentar novamente'),
        ),
      ],
    );
  }
}

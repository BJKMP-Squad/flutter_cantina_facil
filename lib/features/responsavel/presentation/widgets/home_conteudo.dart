import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/ui/app_brand_header.dart';
import '../../../../core/ui/app_child_selector.dart';
import '../../../../core/ui/app_empty_state.dart';
import '../../../../core/ui/app_error_state.dart';
import '../../../../core/ui/app_help_link.dart';
import '../../../../core/ui/app_loading_state.dart';
import '../../../../core/ui/app_purchase_list.dart';
import '../../../../core/ui/app_section_header.dart';
import '../../../../core/ui/models/child_selector_item.dart';
import '../../../../core/ui/models/purchase_card_data.dart';
import '../view_models/dashboard_data.dart';
import 'alerta_saldo_baixo.dart';
import 'filho_destaque_card.dart';
import 'responsavel_resumo_card.dart';

/// Corpo da Home do responsável, já sem acesso a providers.
class HomeConteudo extends StatelessWidget {
  const HomeConteudo({
    super.key,
    required this.saudacao,
    required this.responsavel,
    required this.filhos,
    required this.onFilhoSelecionado,
    required this.compras,
    required this.onVerHistorico,
    required this.onTentarNovamente,
    required this.onLogout,
    required this.onAjuda,
    this.filho,
    this.carregandoCompras = false,
    this.erroCompras,
  });

  final String saudacao;
  final ResponsavelSummaryData responsavel;
  final List<ChildSelectorItem> filhos;
  final ValueChanged<String> onFilhoSelecionado;
  final ChildCardData? filho;
  final List<PurchaseCardData> compras;
  final bool carregandoCompras;
  final Failure? erroCompras;
  final VoidCallback onVerHistorico;
  final VoidCallback onTentarNovamente;
  final VoidCallback onLogout;
  final VoidCallback onAjuda;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filhoAtual = filho;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppBrandHeader(onLogout: onLogout),
        const SizedBox(height: AppSpacing.section),
        Text(saudacao, style: theme.textTheme.headlineMedium),
        const SizedBox(height: AppSpacing.section),
        ResponsavelResumoCard(data: responsavel),
        const SizedBox(height: AppSpacing.section),
        if (filhos.isEmpty)
          const AppEmptyState(
            icon: Icons.family_restroom_outlined,
            title: 'Nenhum dependente vinculado',
            message:
                'Quando um aluno for vinculado ao seu cadastro, ele aparecerá '
                'aqui.',
          )
        else ...[
          AppChildSelector(items: filhos, onSelected: onFilhoSelecionado),
          if (filhoAtual != null) ...[
            const SizedBox(height: AppSpacing.section),
            FilhoDestaqueCard(data: filhoAtual),
            if (filhoAtual.saldoBaixo) ...[
              const SizedBox(height: AppSpacing.inline),
              AlertaSaldoBaixo(data: filhoAtual),
            ],
          ],
        ],
        const SizedBox(height: AppSpacing.section),
        AppSectionHeader(
          title: 'Compras recentes',
          actionLabel: 'Ver tudo',
          onAction: onVerHistorico,
        ),
        const SizedBox(height: AppSpacing.inline),
        if (carregandoCompras)
          const AppLoadingState(message: 'Carregando compras...')
        else if (erroCompras != null)
          AppErrorState(failure: erroCompras!, onRetry: onTentarNovamente)
        else
          AppPurchaseList(
            items: compras,
            emptyTitle: 'Nenhuma compra recente',
            emptyMessage: 'As compras do dependente aparecerão aqui.',
          ),
        const SizedBox(height: AppSpacing.section),
        AppHelpLink(onPressed: onAjuda),
      ],
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/ui/app_brand_header.dart';
import '../../../../core/ui/app_editable_section_header.dart';
import '../../../../core/ui/app_empty_state.dart';
import '../../../../core/ui/app_error_state.dart';
import '../../../../core/ui/app_help_link.dart';
import '../../../../core/ui/app_loading_state.dart';
import '../../../../core/ui/app_section_header.dart';
import '../../domain/entities/dependente.dart';
import '../../domain/entities/responsavel.dart';
import '../mappers/view_mappers.dart';
import '../mutations/sessao_mutations.dart';
import '../providers/dados_cadastrais_provider.dart';
import '../providers/dependentes_provider.dart';
import '../widgets/dependente_card.dart';
import '../widgets/dependente_edit_sheet.dart';
import '../widgets/endereco_card.dart';
import '../widgets/perfil_edit_sheet.dart';
import '../widgets/responsavel_dados_card.dart';

/// Dados cadastrais do responsável, do endereço e dos dependentes.
class DadosCadastraisPage extends ConsumerWidget {
  const DadosCadastraisPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dadosAsync = ref.watch(dadosCadastraisProvider);
    final theme = Theme.of(context);

    return SafeArea(
      child: dadosAsync.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(AppSpacing.screen),
          child: AppLoadingState(message: 'Carregando dados cadastrais...'),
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
          return SingleChildScrollView(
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
                Text('Dados cadastrais', style: theme.textTheme.headlineMedium),
                const SizedBox(height: AppSpacing.section),
                AppEditableSectionHeader(
                  title: 'Responsável',
                  onEdit: () => _abrirPerfil(
                    context,
                    dados.responsavel,
                    titulo: 'Editar responsável',
                  ),
                ),
                const SizedBox(height: AppSpacing.inline),
                ResponsavelDadosCard(
                  fields: responsavelFieldsFrom(dados.responsavel),
                ),
                const SizedBox(height: AppSpacing.section),
                AppEditableSectionHeader(
                  title: 'Endereço',
                  onEdit: () => _abrirPerfil(
                    context,
                    dados.responsavel,
                    titulo: 'Editar endereço',
                  ),
                ),
                const SizedBox(height: AppSpacing.inline),
                EnderecoCard(
                  fields: enderecoFieldsFrom(dados.responsavel.endereco),
                ),
                const SizedBox(height: AppSpacing.section),
                const AppSectionHeader(title: 'Dependentes'),
                const SizedBox(height: AppSpacing.inline),
                if (dados.semDependentes)
                  const AppEmptyState(
                    icon: Icons.family_restroom_outlined,
                    title: 'Nenhum dependente vinculado',
                    message:
                        'Quando um aluno for vinculado ao seu cadastro, ele '
                        'aparecerá aqui.',
                  )
                else
                  for (final dependente in dados.dependentes) ...[
                    DependenteCard(
                      data: dependenteResumoFrom(dependente),
                      onEdit: () => _abrirDependente(context, dependente),
                    ),
                    if (dependente != dados.dependentes.last)
                      const SizedBox(height: AppSpacing.inline),
                  ],
                const SizedBox(height: AppSpacing.section),
                AppHelpLink(onPressed: () => mostrarAjudaPadrao(context)),
              ],
            ),
          );
        },
      ),
    );
  }
}

Future<void> _abrirPerfil(
  BuildContext context,
  Responsavel responsavel, {
  required String titulo,
}) async {
  final salvou = await _mostrarSheet<bool>(
    context,
    PerfilEditSheet(responsavel: responsavel, titulo: titulo),
  );
  if (salvou == true && context.mounted) {
    _mostrarSalvo(context);
  }
}

Future<void> _abrirDependente(
  BuildContext context,
  Dependente dependente,
) async {
  final salvou = await _mostrarSheet<bool>(
    context,
    DependenteEditSheet(dependente: dependenteResumoFrom(dependente)),
  );
  if (salvou == true && context.mounted) {
    _mostrarSalvo(context);
  }
}

Future<T?> _mostrarSheet<T>(BuildContext context, Widget child) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => child,
  );
}

void _mostrarSalvo(BuildContext context) {
  ScaffoldMessenger.of(context)
      .showSnackBar(const SnackBar(content: Text('Dados atualizados.')));
}

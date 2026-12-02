import 'package:flutter/material.dart';

import '../../../../../core/constants/app_routes.dart';
import '../../../../../core/ui/responsavel/responsavel_header.dart';
import '../../../../../core/ui/responsavel/campo_rotulado_card.dart';
import '../../../../../core/ui/responsavel/responsavel_bottom_nav.dart';
import '../../../../../core/ui/responsavel/responsavel_palette.dart';
import '../../domain/models/dependente_cadastro_model.dart';
import '../../domain/models/endereco_model.dart';
import '../../domain/models/perfil_responsavel_model.dart';
import '../providers/responsavel_controller.dart';
import 'editar_dependente_page.dart';
import 'editar_endereco_page.dart';
import 'editar_responsavel_page.dart';
import 'historico_compras_page.dart';

/// Navegação da barra inferior (compartilhada entre as telas do módulo).
/// 0 = Home, 1 = Dados, 2 = Histórico.
void navegarAbaResponsavel(
    BuildContext context,
    ResponsavelController controller,
    int destino,
    int atual,
    ) {
  if (destino == atual) return;

  if (destino == 0) {
    // Volta para a Home e limpa as telas empilhadas.
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.home,
          (route) => false,
    );
    return;
  }

  final Widget page = destino == 1
      ? DadosCadastraisPage(controller: controller)
      : HistoricoComprasPage(controller: controller);
  Navigator.of(context).pushReplacement(PageRouteBuilder<void>(
    pageBuilder: (_, __, ___) => page,
    transitionDuration: Duration.zero,
    reverseTransitionDuration: Duration.zero,
  ));
}

/// Sai da conta e volta para o login, limpando as telas anteriores.
void sairResponsavel(BuildContext context) {
  Navigator.of(context).pushNamedAndRemoveUntil(
    AppRoutes.home,
        (route) => false,
  );
}

class DadosCadastraisPage extends StatelessWidget {
  const DadosCadastraisPage({super.key, required this.controller});

  final ResponsavelController controller;

  Future<void> _editarPerfil(BuildContext context) async {
    final PerfilResponsavelModel? r =
    await Navigator.of(context).push<PerfilResponsavelModel>(
      MaterialPageRoute(
          builder: (_) => EditarResponsavelPage(perfil: controller.perfil)),
    );
    if (r != null) await controller.atualizarPerfil(r);
  }

  Future<void> _editarEndereco(BuildContext context) async {
    final EnderecoModel? r = await Navigator.of(context).push<EnderecoModel>(
      MaterialPageRoute(
          builder: (_) => EditarEnderecoPage(endereco: controller.endereco)),
    );
    if (r != null) await controller.atualizarEndereco(r);
  }

  Future<void> _editarDependente(
      BuildContext context, DependenteCadastroModel d) async {
    final DependenteCadastroModel? r =
    await Navigator.of(context).push<DependenteCadastroModel>(
      MaterialPageRoute(builder: (_) => EditarDependentePage(dependente: d)),
    );
    if (r != null) await controller.atualizarDependente(r);
  }

  void _aviso(BuildContext context, String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final p = controller.perfil;
        final e = controller.endereco;
        final deps = controller.dependentes;
        return Scaffold(
          backgroundColor: RP.bg,
          bottomNavigationBar: ResponsavelBottomNav(
            indiceAtual: 1,
            onTap: (i) => navegarAbaResponsavel(context, controller, i, 1),
          ),
          body: SafeArea(
            child: controller.carregando
                ? const Center(child: CircularProgressIndicator(color: RP.wine))
                : Column(
              children: [
                ResponsavelHeader(
                  onSair: () => sairResponsavel(context),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    children: [
                      const Align(
                          alignment: Alignment.centerLeft,
                          child: LinkVoltar('Voltar')),
                      Text('Dados cadastrais',
                          style: rpText(context,
                              size: 30, weight: FontWeight.w800)),
                      const SizedBox(height: 6),
                      Text('Seus dados e os de seus filhos cadastrados.',
                          style:
                          rpText(context, size: 14, color: RP.muted)),
                      const SizedBox(height: 18),
                      SecaoCard(
                        icone: Icons.person_outline,
                        titulo: 'Dados do responsável',
                        onEditar: () => _editarPerfil(context),
                        child: Column(children: [
                          CampoRotulado(
                              rotulo: 'Responsável', valor: p.nome),
                          CampoRotulado(
                              rotulo: 'Telefone principal',
                              valor: p.telefonePrincipal,
                              subtitulo: p.tipoTelefonePrincipal),
                          CampoRotulado(
                              rotulo: 'Contato alternativo',
                              valor: p.contatoAlternativo),
                          CampoRotulado(
                              rotulo: 'Telefone alternativo',
                              valor: p.telefoneAlternativo,
                              subtitulo: p.tipoTelefoneAlternativo),
                        ]),
                      ),
                      const SizedBox(height: 16),
                      SecaoCard(
                        icone: Icons.location_on_outlined,
                        titulo: 'Endereço',
                        onEditar: () => _editarEndereco(context),
                        child: Column(children: [
                          CampoRotulado(
                              rotulo: 'Logradouro', valor: e.logradouro),
                          CampoRotulado(rotulo: 'Bairro', valor: e.bairro),
                          CampoRotulado(rotulo: 'CEP', valor: e.cep),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                  child: CampoRotulado(
                                      rotulo: 'Cidade',
                                      valor: e.cidade)),
                              const SizedBox(width: 12),
                              Expanded(
                                  child: CampoRotulado(
                                      rotulo: 'Estado',
                                      valor: e.estado)),
                            ],
                          ),
                          CampoRotulado(
                              rotulo: 'Complemento',
                              valor: e.complementoExibicao),
                        ]),
                      ),
                      const SizedBox(height: 22),
                      Row(
                        children: [
                          Expanded(
                            child: Text('Dependentes',
                                style: rpText(context,
                                    size: 20, weight: FontWeight.w800)),
                          ),
                          Text('${deps.length} dependentes',
                              style: rpText(context,
                                  size: 13, color: RP.muted)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      for (final d in deps) ...[
                        _DependenteCadastroCard(
                          dependente: d,
                          onEditar: () => _editarDependente(context, d),
                        ),
                        const SizedBox(height: 12),
                      ],
                      const SizedBox(height: 4),
                      BotaoSecundario(
                        texto: 'Solicitar recarga',
                        icone: Icons.chat_bubble_outline,
                        onTap: () => _aviso(
                            context, 'Solicitação de recarga enviada.'),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: TextButton.icon(
                          onPressed: () => _aviso(
                              context, 'Abrindo contato com o admin...'),
                          icon: const Icon(Icons.chat_bubble_outline,
                              size: 16, color: RP.wine),
                          label: Text('Precisa de ajuda? Fale com o admin',
                              style: rpText(context,
                                  size: 13,
                                  weight: FontWeight.w700,
                                  color: RP.wine)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DependenteCadastroCard extends StatelessWidget {
  const _DependenteCadastroCard(
      {required this.dependente, required this.onEditar});

  final DependenteCadastroModel dependente;
  final VoidCallback onEditar;

  @override
  Widget build(BuildContext context) {
    final d = dependente;
    return CardCreme(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AvatarInicial(d.inicial),
              const SizedBox(width: 12),
              Expanded(
                child: Text(d.nome,
                    style: rpText(context, size: 17, weight: FontWeight.w800)),
              ),
              StatusBadge(
                texto: d.saldoBaixo ? 'Saldo baixo' : 'Ativo',
                saldoBaixo: d.saldoBaixo,
              ),
              const SizedBox(width: 10),
              BotaoEditar(onTap: onEditar),
            ],
          ),
          const SizedBox(height: 14),
          Text('Instituição',
              style: rpText(context, size: 12, color: RP.muted)),
          const SizedBox(height: 2),
          Text(d.instituicao, style: rpText(context, size: 15)),
          const SizedBox(height: 12),
          Text('Ano / Turma',
              style: rpText(context, size: 12, color: RP.muted)),
          const SizedBox(height: 2),
          Text(d.anoTurma, style: rpText(context, size: 15)),
        ],
      ),
    );
  }
}
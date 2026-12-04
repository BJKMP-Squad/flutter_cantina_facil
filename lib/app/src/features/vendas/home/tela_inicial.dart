import 'package:flutter/material.dart';

import 'package:flutter_cantina_facil/app/src/core/ui/app_colors.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/estoque/tela_consulta_estoque.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/historico_vendas/tela_historico_vendas.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/home/home_dependencias.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/home/widgets/menu_card.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/recarga/tela_recarga.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/tela_busca_cliente.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/unidade/tela_selecao_unidade.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/unidade/unidade_controller.dart';

class TelaInicial extends StatelessWidget {
  final HomeDependencias dependencias;

  /// Nome do usuário autenticado (opcional).
  final String? nomeUsuario;

  const TelaInicial({
    super.key,
    required this.dependencias,
    this.nomeUsuario,
  });

  static const String nomeApp = 'Cantina Fácil';

  String get _saudacao {
    final hora = DateTime.now().hour;
    final base = hora < 12
        ? 'Bom dia'
        : hora < 18
        ? 'Boa tarde'
        : 'Boa noite';
    final nome = nomeUsuario?.trim();
    return (nome == null || nome.isEmpty) ? base : '$base, $nome';
  }

  void _abrir(BuildContext context, Widget tela) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => tela));
  }

  void _abrirUnidade(BuildContext context) =>
      _abrir(context, TelaSelecaoUnidade(repository: dependencias.unidades));

  Future<void> _sair(BuildContext context) async {
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Sair do aplicativo'),
        content: const Text('Deseja realmente sair da sua conta?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('Sair'),
          ),
        ],
      ),
    );
    if (confirmou != true || !context.mounted) return;

    try {
      await dependencias.onLogout(); // logout já existente no app
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível sair. Tente novamente.')),
      );
      return;
    }
    UnidadeController.instance.limpar();
    if (!context.mounted) return;

    // Remove TODAS as telas internas: o botão voltar não retorna a elas.
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: dependencias.loginBuilder),
          (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final itens = <_ItemMenu>[
      _ItemMenu(
        titulo: 'Vendas',
        descricao: 'Realizar uma nova venda',
        icone: Icons.shopping_cart_rounded,
        estilo: MenuCardEstilo.destaque,
        onTap: () => _abrir(context, const TelaBuscaCliente()),
      ),
      _ItemMenu(
        titulo: 'Histórico de vendas',
        descricao: 'Consultar vendas realizadas',
        icone: Icons.history_rounded,
        onTap: () => _abrir(
            context, TelaHistoricoVendas(repository: dependencias.historico)),
      ),
      _ItemMenu(
        titulo: 'Unidade',
        descricao: 'Selecionar unidade de trabalho',
        icone: Icons.store_rounded,
        onTap: () => _abrirUnidade(context),
      ),
      _ItemMenu(
        titulo: 'Recarga',
        descricao: 'Recarregar carteira do aluno',
        icone: Icons.smartphone_rounded,
        onTap: () =>
            _abrir(context, TelaRecarga(repository: dependencias.recarga)),
      ),
      _ItemMenu(
        titulo: 'Estoque',
        descricao: 'Consultar produtos',
        icone: Icons.inventory_2_rounded,
        onTap: () => _abrir(
            context, TelaConsultaEstoque(repository: dependencias.estoque)),
      ),
      _ItemMenu(
        titulo: 'Sair',
        descricao: 'Encerrar a sessão',
        icone: Icons.logout_rounded,
        estilo: MenuCardEstilo.perigo,
        onTap: () => _sair(context),
      ),
      // Novas funcionalidades entram aqui.
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Column(
              children: [
                _Cabecalho(
                  saudacao: _saudacao,
                  onTapUnidade: () => _abrirUnidade(context),
                ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final colunas = constraints.maxWidth >= 600 ? 3 : 2;
                      return GridView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: colunas,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          mainAxisExtent: 176,
                        ),
                        itemCount: itens.length,
                        itemBuilder: (_, i) {
                          final item = itens[i];
                          return MenuCard(
                            titulo: item.titulo,
                            descricao: item.descricao,
                            icone: item.icone,
                            estilo: item.estilo,
                            onTap: item.onTap,
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ItemMenu {
  final String titulo;
  final String descricao;
  final IconData icone;
  final VoidCallback onTap;
  final MenuCardEstilo estilo;

  const _ItemMenu({
    required this.titulo,
    required this.descricao,
    required this.icone,
    required this.onTap,
    this.estilo = MenuCardEstilo.normal,
  });
}

class _Cabecalho extends StatelessWidget {
  final String saudacao;
  final VoidCallback onTapUnidade;

  const _Cabecalho({required this.saudacao, required this.onTapUnidade});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // TODO: trocar pelo logo real: Image.asset('assets/logo.png', height: 36)
              const Icon(Icons.storefront_rounded,
                  size: 36, color: AppColors.primary),
              const SizedBox(width: 10),
              const Text(
                TelaInicial.nomeApp,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            saudacao,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'O que você deseja fazer?',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.text.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 14),
          AnimatedBuilder(
            animation: UnidadeController.instance,
            builder: (context, _) {
              final unidade = UnidadeController.instance.selecionada;
              return InkWell(
                onTap: onTapUnidade,
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.chip,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.store_rounded,
                          size: 18, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          unidade == null
                              ? 'Selecionar unidade'
                              : 'Unidade: ${unidade.nome}',
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.keyboard_arrow_down_rounded,
                          size: 20, color: AppColors.primary),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
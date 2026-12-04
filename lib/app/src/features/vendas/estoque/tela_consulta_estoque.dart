import 'package:flutter/material.dart';

import 'package:flutter_cantina_facil/app/src/core/ui/vendas/app_botao_contorno.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/vendas/app_campo_busca.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/app_colors.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/vendas/app_estados.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/vendas/app_tela_interna.dart';
import 'package:flutter_cantina_facil/app/src/core/utils/formatadores.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/unidade/unidade_controller.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/estoque/estoque_repository.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/estoque/produto_estoque.dart';

class TelaConsultaEstoque extends StatefulWidget {
  final EstoqueRepository repository;

  /// Opcional: se informado, mostra o botão "Ajustar" em cada produto
  /// (use para ligar à tela/serviço de ajuste que o app já possui).
  final Future<void> Function(ProdutoEstoque produto)? onAjustar;

  const TelaConsultaEstoque({
    super.key,
    required this.repository,
    this.onAjustar,
  });

  @override
  State<TelaConsultaEstoque> createState() => _TelaConsultaEstoqueState();
}

class _TelaConsultaEstoqueState extends State<TelaConsultaEstoque> {
  late Future<List<ProdutoEstoque>> _futuro;
  String _filtro = '';

  Future<List<ProdutoEstoque>> _buscar() => widget.repository
      .listar(unidadeId: UnidadeController.instance.selecionada?.id);

  @override
  void initState() {
    super.initState();
    _futuro = _buscar();
  }

  void _recarregar() => setState(() => _futuro = _buscar());

  @override
  Widget build(BuildContext context) {
    return AppTelaInterna(
      titulo: 'Estoque',
      subtitulo: 'Consulte a quantidade disponível de cada produto.',
      child: FutureBuilder<List<ProdutoEstoque>>(
        future: _futuro,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const AppCarregando();
          }
          if (snapshot.hasError) {
            return AppEstadoErro(onTentarNovamente: _recarregar);
          }
          final busca = _filtro.trim().toLowerCase();
          final lista = (snapshot.data ?? const <ProdutoEstoque>[])
              .where((p) =>
          p.nome.toLowerCase().contains(busca) ||
              p.codigo.toLowerCase().contains(busca))
              .toList();

          return Column(
            children: [
              AppCampoBusca(
                hint: 'Pesquisar por nome ou código',
                onChanged: (v) => setState(() => _filtro = v),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: lista.isEmpty
                    ? const AppEstadoVazio(
                  icone: Icons.inventory_2_outlined,
                  mensagem: 'Nenhum produto encontrado.',
                )
                    : RefreshIndicator(
                  color: AppColors.primary,
                  onRefresh: () async => _recarregar(),
                  child: ListView.separated(
                    itemCount: lista.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => _ProdutoTile(
                      produto: lista[i],
                      onAjustar: widget.onAjustar == null
                          ? null
                          : () async {
                        await widget.onAjustar!(lista[i]);
                        if (mounted) _recarregar();
                      },
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ProdutoTile extends StatelessWidget {
  final ProdutoEstoque produto;
  final VoidCallback? onAjustar;

  const _ProdutoTile({required this.produto, this.onAjustar});

  @override
  Widget build(BuildContext context) {
    final semEstoque = produto.quantidade <= 0;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  produto.nome,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Cód. ${produto.codigo}'
                      '${produto.preco != null ? ' • ${formatarMoeda(produto.preco!)}' : ''}',
                  style: TextStyle(
                      fontSize: 14, color: AppColors.text.withOpacity(0.75)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${formatarQuantidade(produto.quantidade)} ${produto.unidadeMedida}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: semEstoque ? AppColors.danger : AppColors.primary,
                ),
              ),
              Text(
                semEstoque ? 'Sem estoque' : 'Disponível',
                style: const TextStyle(fontSize: 13, color: AppColors.hint),
              ),
            ],
          ),
          if (onAjustar != null) ...[
            const SizedBox(width: 12),
            AppBotaoContorno(text: 'Ajustar', onPressed: onAjustar),
          ],
        ],
      ),
    );
  }
}
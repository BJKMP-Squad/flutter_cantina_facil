import 'package:flutter/material.dart';

import '../../../../../core/ui/responsavel/responsavel_header.dart';
import '../../../../../core/ui/responsavel/campo_rotulado_card.dart';
import '../../../../../core/ui/responsavel/compra_historico_card.dart';
import '../../../../../core/ui/responsavel/responsavel_bottom_nav.dart';
import '../../../../../core/ui/responsavel/responsavel_palette.dart';
import '../../../../../core/utils/responsavel/formatters.dart';
import '../providers/responsavel_controller.dart';
import 'dados_cadastrais_page.dart';

class HistoricoComprasPage extends StatelessWidget {
  const HistoricoComprasPage({super.key, required this.controller});

  final ResponsavelController controller;

  void _aviso(BuildContext context, String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  Future<void> _escolherData(BuildContext context, bool inicio) async {
    final DateTime inicial =
    inicio ? controller.periodoDeExibicao : controller.periodoAteExibicao;
    final DateTime? d = await showDatePicker(
      context: context,
      initialDate: inicial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (d == null) return;
    inicio ? controller.definirPeriodoDe(d) : controller.definirPeriodoAte(d);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final compras = controller.comprasFiltradas;
        return Scaffold(
          backgroundColor: RP.bg,
          bottomNavigationBar: ResponsavelBottomNav(
            indiceAtual: 2,
            onTap: (i) => navegarAbaResponsavel(context, controller, i, 2),
          ),
          body: SafeArea(
            child: controller.carregando
                ? const Center(child: CircularProgressIndicator(color: RP.wine))
                : Column(
              children: [
                ResponsavelHeader(
                  onSair: () => _aviso(context, 'Sair em breve.'),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    children: [
                      const Align(
                          alignment: Alignment.centerLeft,
                          child: LinkVoltar('Voltar')),
                      Text('Histórico de compras',
                          style: rpText(context,
                              size: 28, weight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text('Acompanhe o consumo dos seus filhos.',
                          style:
                          rpText(context, size: 14, color: RP.muted)),
                      const SizedBox(height: 16),
                      _chips(context),
                      const SizedBox(height: 14),
                      _totalGasto(context),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                              child: _miniCard(context, 'Compras',
                                  '${controller.quantidadeCompras}')),
                          const SizedBox(width: 12),
                          Expanded(
                              child: _miniCard(context, 'Favorito',
                                  controller.produtoFavorito,
                                  emoji: '🧁')),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _filtros(context),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Text('Histórico detalhado',
                                style: rpText(context,
                                    size: 18, weight: FontWeight.w800)),
                          ),
                          Text('${controller.quantidadeCompras} compras',
                              style: rpText(context,
                                  size: 12,
                                  weight: FontWeight.w700,
                                  color: RP.wine)),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text('Da mais recente a mais antiga',
                          style:
                          rpText(context, size: 12, color: RP.muted)),
                      const SizedBox(height: 12),
                      if (compras.isEmpty)
                        CardCreme(
                          child: Center(
                            child: Text('Nenhuma compra encontrada.',
                                style: rpText(context,
                                    size: 14, color: RP.muted)),
                          ),
                        ),
                      for (final c in compras) ...[
                        CompraHistoricoCard(
                          compra: c,
                          nomeDependente:
                          controller.dependentePorId(c.dependenteId)?.nome ?? '-',
                          instituicao:
                          controller.dependentePorId(c.dependenteId)?.instituicao ?? '-',
                        ),
                        const SizedBox(height: 12),
                      ],
                      Center(
                        child: Text(
                          '${compras.length} registros disponíveis no relatório de referência.',
                          style: rpText(context, size: 11, color: RP.muted),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Center(
                        child: TextButton.icon(
                          onPressed: () => _aviso(
                              context, 'Abrindo WhatsApp da cantina...'),
                          icon: const Icon(Icons.chat_bubble_outline,
                              size: 16, color: RP.wine),
                          label: Text('Precisa de ajuda? Fale com a cantina',
                              style: rpText(context,
                                  size: 13,
                                  weight: FontWeight.w700,
                                  color: RP.wine)),
                        ),
                      ),
                      Center(
                        child: Text('Atendimento via WhatsApp',
                            style: rpText(context,
                                size: 11, color: RP.muted)),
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

  Widget _chips(BuildContext context) {
    Widget chip({
      required String texto,
      required bool ativo,
      required VoidCallback onTap,
      Widget? leading,
    }) {
      return Expanded(
        child: Material(
          color: ativo ? RP.wine : RP.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: ativo ? RP.wine : RP.border),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (leading != null) ...[leading, const SizedBox(width: 6)],
                  Flexible(
                    child: Text(texto,
                        overflow: TextOverflow.ellipsis,
                        style: rpText(context,
                            size: 13,
                            weight: FontWeight.w700,
                            color: ativo ? Colors.white : RP.text)),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final bool todos = controller.dependenteFiltroId == null;
    return Row(
      children: [
        chip(
          texto: 'Todos os filhos',
          ativo: todos,
          onTap: () => controller.selecionarDependente(null),
          leading: Icon(Icons.people_outline,
              size: 18, color: todos ? Colors.white : RP.wine),
        ),
        for (final d in controller.dependentes) ...[
          const SizedBox(width: 8),
          chip(
            texto: Formatters.primeiroNome(d.nome),
            ativo: controller.dependenteFiltroId == d.id,
            onTap: () => controller.selecionarDependente(d.id),
            leading: AvatarInicial(d.inicial, tamanho: 22),
          ),
        ],
      ],
    );
  }

  Widget _totalGasto(BuildContext context) {
    return CardCreme(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total gasto',
                    style: rpText(context, size: 13, color: RP.muted)),
                const SizedBox(height: 4),
                Text(Formatters.moeda(controller.totalGasto),
                    style: rpText(context,
                        size: 30, weight: FontWeight.w800, color: RP.wine)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: RP.avatar, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.calendar_today_outlined,
                color: RP.wine, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _miniCard(BuildContext context, String rotulo, String valor,
      {String? emoji}) {
    return CardCreme(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(rotulo, style: rpText(context, size: 13, color: RP.muted)),
          const SizedBox(height: 6),
          Row(
            children: [
              if (emoji != null) ...[
                Text(emoji, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(valor,
                    overflow: TextOverflow.ellipsis,
                    style: rpText(context, size: 22, weight: FontWeight.w800)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _campoData(BuildContext context, String rotulo, DateTime data,
      bool inicio) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(rotulo, style: rpText(context, size: 12, color: RP.muted)),
          const SizedBox(height: 6),
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => _escolherData(context, inicio),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: RP.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: RP.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(Formatters.dataCompleta(data),
                        style: rpText(context, size: 14)),
                  ),
                  const Icon(Icons.calendar_today_outlined,
                      size: 16, color: RP.wine),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filtros(BuildContext context) {
    return CardCreme(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.tune, color: RP.wine, size: 20),
            const SizedBox(width: 8),
            Text('Filtrar consumo',
                style: rpText(context, size: 16, weight: FontWeight.w800)),
          ]),
          const SizedBox(height: 14),
          Row(
            children: [
              _campoData(context, 'Período — de', controller.periodoDeExibicao, true),
              const SizedBox(width: 12),
              _campoData(context, 'Período — até', controller.periodoAteExibicao, false),
            ],
          ),
          const SizedBox(height: 14),
          Text('Produto', style: rpText(context, size: 12, color: RP.muted)),
          const SizedBox(height: 6),
          DropdownButtonFormField<String?>(
            value: controller.produtoFiltro,
            isExpanded: true,
            icon: const Icon(Icons.keyboard_arrow_down, color: RP.wine),
            dropdownColor: RP.card,
            decoration: rpInput().copyWith(fillColor: RP.card),
            items: [
              DropdownMenuItem<String?>(
                  value: null,
                  child: Text('Todos os produtos',
                      style: rpText(context, size: 14))),
              for (final p in controller.produtos)
                DropdownMenuItem<String?>(
                    value: p, child: Text(p, style: rpText(context, size: 14))),
            ],
            onChanged: controller.selecionarProduto,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: BotaoPrimario(
                  texto: 'Filtrar',
                  icone: Icons.search,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(
                            '${controller.comprasFiltradas.length} compra(s) encontrada(s).')));
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: BotaoSecundario(
                  texto: 'Exportar PDF',
                  icone: Icons.file_download_outlined,
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Exportação de PDF em breve.'))),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
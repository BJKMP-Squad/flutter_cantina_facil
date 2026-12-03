import 'package:flutter/material.dart';

import 'package:flutter_cantina_facil/app/src/core/ui/app_colors.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/vendas/app_campo_busca.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/vendas/app_estados.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/vendas/app_tela_interna.dart';
import 'package:flutter_cantina_facil/app/src/core/utils/formatadores.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/historico_vendas/historico_vendas_repository.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/historico_vendas/venda_historico.dart';

class TelaHistoricoVendas extends StatefulWidget {
  final HistoricoVendasRepository repository;

  const TelaHistoricoVendas({super.key, required this.repository});

  @override
  State<TelaHistoricoVendas> createState() => _TelaHistoricoVendasState();
}

class _TelaHistoricoVendasState extends State<TelaHistoricoVendas> {
  late Future<List<VendaHistorico>> _futuro;
  String _filtro = '';

  @override
  void initState() {
    super.initState();
    _futuro = widget.repository.listar();
  }

  void _recarregar() => setState(() => _futuro = widget.repository.listar());

  @override
  Widget build(BuildContext context) {
    return AppTelaInterna(
      titulo: 'Histórico de vendas',
      subtitulo: 'Todas as vendas registradas no sistema.',
      child: FutureBuilder<List<VendaHistorico>>(
        future: _futuro,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const AppCarregando();
          }
          if (snapshot.hasError) {
            return AppEstadoErro(onTentarNovamente: _recarregar);
          }
          final vendas = snapshot.data ?? const <VendaHistorico>[];
          final busca = _filtro.trim().toLowerCase();
          final lista = vendas
              .where((v) =>
          v.cliente.toLowerCase().contains(busca) ||
              v.numero.toLowerCase().contains(busca))
              .toList();

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Vendas registradas',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.chip,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${vendas.length} ${vendas.length == 1 ? 'venda' : 'vendas'}',
                        style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.text),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                AppCampoBusca(
                  hint: 'Nome do aluno ou nº da venda',
                  onChanged: (v) => setState(() => _filtro = v),
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: lista.isEmpty
                      ? const AppEstadoVazio(
                    icone: Icons.receipt_long_outlined,
                    mensagem: 'Nenhuma venda encontrada.',
                  )
                      : RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () async => _recarregar(),
                    child: ListView.separated(
                      itemCount: lista.length,
                      separatorBuilder: (_, __) =>
                      const SizedBox(height: 12),
                      itemBuilder: (_, i) => _VendaTile(venda: lista[i]),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _VendaTile extends StatelessWidget {
  final VendaHistorico venda;

  const _VendaTile({required this.venda});

  Color get _corStatus {
    switch (venda.status) {
      case StatusVenda.concluida:
        return const Color(0xFF2E7D32);
      case StatusVenda.cancelada:
        return AppColors.danger;
      case StatusVenda.pendente:
        return AppColors.text.withOpacity(0.7);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceAlt,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  venda.cliente,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${formatarDataHora(venda.data)} • #${venda.numero}',
                  style: TextStyle(
                      fontSize: 14, color: AppColors.text.withOpacity(0.8)),
                ),
                if (venda.formaPagamento != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.chip,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      venda.formaPagamento!,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatarMoeda(venda.valorTotal),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                venda.status.rotulo,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _corStatus),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
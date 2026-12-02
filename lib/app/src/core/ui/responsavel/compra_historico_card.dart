import 'package:flutter/material.dart';

import 'package:flutter_cantina_facil/app/src/core/features/responsavel/auth/domain/models/historico_compra_model.dart';
import 'package:flutter_cantina_facil/app/src/core/utils/responsavel/formatters.dart';
import '../../../features/responsavel/auth/domain/models/historico_compra_model.dart';
import 'campo_rotulado_card.dart';
import 'responsavel_palette.dart';

class CompraHistoricoCard extends StatelessWidget {
  const CompraHistoricoCard({
    super.key,
    required this.compra,
    required this.nomeDependente,
    required this.instituicao,
  });

  final HistoricoCompraModel compra;
  final String nomeDependente;
  final String instituicao;

  String get _emoji {
    final String p = compra.produto.toLowerCase();
    if (p.contains('cupcake')) return '🧁';
    if (p.contains('cookie')) return '🍪';
    if (p.contains('donut')) return '🍩';
    if (p.contains('bolo')) return '🍰';
    if (p.contains('pudim')) return '🍮';
    return '🍽️';
  }

  @override
  Widget build(BuildContext context) {
    return CardCreme(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.schedule, size: 16, color: RP.wine),
              const SizedBox(width: 6),
              Text(Formatters.dataCurta(compra.data),
                  style: rpText(context, size: 13, color: RP.muted)),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: RP.pinkBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(Formatters.primeiroNome(nomeDependente),
                    style: rpText(context,
                        size: 12, weight: FontWeight.w700, color: RP.wine)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: RP.avatar, borderRadius: BorderRadius.circular(10)),
                child: Text(_emoji, style: const TextStyle(fontSize: 20)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(compra.produto,
                        style: rpText(context,
                            size: 15, weight: FontWeight.w800)),
                    Text(Formatters.unidades(compra.quantidade),
                        style: rpText(context, size: 12, color: RP.muted)),
                  ],
                ),
              ),
              Text(Formatters.moeda(compra.valor),
                  style: rpText(context,
                      size: 16, weight: FontWeight.w800, color: RP.wine)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                      color: RP.wine, shape: BoxShape.circle)),
              const SizedBox(width: 8),
              Text('$nomeDependente · $instituicao',
                  style: rpText(context, size: 12, color: RP.muted)),
            ],
          ),
        ],
      ),
    );
  }
}

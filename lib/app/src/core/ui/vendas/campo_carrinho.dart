import 'package:flutter/material.dart';

import 'venda_cores.dart';
import 'venda_moeda.dart';

class ItemCarrinho {
  const ItemCarrinho({
    required this.nome,
    required this.quantidade,
    required this.valorUnitarioEmCentavos,
  }) : assert(quantidade > 0);

  final String nome;
  final int quantidade;
  final int valorUnitarioEmCentavos;

  int get subtotalEmCentavos => quantidade * valorUnitarioEmCentavos;
}

class CampoCarrinho extends StatelessWidget {
  const CampoCarrinho({
    super.key,
    required this.itens,
  });

  final List<ItemCarrinho> itens;

  @override
  Widget build(BuildContext context) {
    final total = itens.fold<int>(
      0,
          (soma, item) => soma + item.subtotalEmCentavos,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: VendaCores.vendaSuperficie,
        border: Border.all(color: VendaCores.vendaBorda),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Carrinho',
            style: TextStyle(
              color: VendaCores.vendaTexto,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          if (itens.isEmpty)
            const Text(
              'Nenhum produto selecionado',
              style: TextStyle(color: VendaCores.vendaTextoSecundario),
            ),
          for (final item in itens)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      item.nome,
                      style: const TextStyle(
                        color: VendaCores.vendaTexto,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      '${item.quantidade} × '
                          '${formatarReais(item.valorUnitarioEmCentavos)}',
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        color: VendaCores.vendaTextoSecundario,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const Divider(color: VendaCores.vendaBorda, height: 16),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Total',
                  style: TextStyle(
                    color: VendaCores.vendaTexto,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  formatarReais(total),
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: VendaCores.primary,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
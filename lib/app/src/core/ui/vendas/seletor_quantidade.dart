import 'package:flutter/material.dart';

import 'venda_cores.dart';

class SeletorQuantidade extends StatelessWidget {
  const SeletorQuantidade({
    super.key,
    required this.quantidade,
    required this.onChanged,
    this.quantidadeMaxima,
  }) : assert(quantidade >= 0);

  final int quantidade;
  final ValueChanged<int> onChanged;
  final int? quantidadeMaxima;

  @override
  Widget build(BuildContext context) {
    final maximo = quantidadeMaxima;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: VendaCores.vendaSuperficie,
        border: Border.all(color: VendaCores.vendaBorda),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: quantidade > 0
                ? () => onChanged(quantidade - 1)
                : null,
            tooltip: 'Diminuir quantidade',
            color: VendaCores.primary,
            icon: const Icon(Icons.remove, size: 17),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 16),
            child: Text(
              '$quantidade',
              textAlign: TextAlign.center,
              semanticsLabel: 'Quantidade: $quantidade',
              style: const TextStyle(
                color: VendaCores.vendaTexto,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            onPressed: maximo == null || quantidade < maximo
                ? () => onChanged(quantidade + 1)
                : null,
            tooltip: 'Aumentar quantidade',
            color: VendaCores.primary,
            icon: const Icon(Icons.add, size: 17),
          ),
        ],
      ),
    );
  }
}
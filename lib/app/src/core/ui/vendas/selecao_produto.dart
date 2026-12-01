import 'package:flutter/material.dart';

import 'venda_cores.dart';

class SelecaoProduto extends StatelessWidget {
  const SelecaoProduto({
    super.key,
    required this.nome,
    required this.selecionado,
    required this.onChanged,
  });

  final String nome;
  final bool selecionado;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: selecionado,
      onChanged: (valor) => onChanged(valor ?? false),
      semanticLabel: 'Selecionar $nome',
      activeColor: VendaCores.primary,
      checkColor: Colors.white,
      side: const BorderSide(color: VendaCores.primary),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
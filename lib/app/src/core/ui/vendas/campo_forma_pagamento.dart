import 'package:flutter/material.dart';

import 'venda_cores.dart';

enum FormaPagamento {
  credito('Crédito'),
  cartao('Cartão'),
  dinheiro('Dinheiro'),
  pix('Pix');

  const FormaPagamento(this.rotulo);

  final String rotulo;
}

class CampoFormaPagamento extends StatelessWidget {
  const CampoFormaPagamento({
    super.key,
    required this.selecionada,
    required this.onChanged,
  });

  final FormaPagamento? selecionada;
  final ValueChanged<FormaPagamento> onChanged;

  @override
  Widget build(BuildContext context) {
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
            'Forma de pagamento',
            style: TextStyle(
              color: VendaCores.vendaTexto,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          LayoutBuilder(
            builder: (context, constraints) {
              const espaco = 10.0;
              final largura = constraints.maxWidth;
              final larguraOpcao =
              largura >= 220 ? (largura - espaco) / 2 : largura;

              return Wrap(
                spacing: espaco,
                runSpacing: 4,
                children: [
                  for (final forma in FormaPagamento.values)
                    SizedBox(
                      width: larguraOpcao,
                      child: _botao(forma),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _botao(FormaPagamento forma) {
    final ativa = forma == selecionada;

    return Semantics(
      selected: ativa,
      inMutuallyExclusiveGroup: true,
      child: OutlinedButton(
        onPressed: () => onChanged(forma),
        style: OutlinedButton.styleFrom(
          backgroundColor:
          ativa ? VendaCores.primary : VendaCores.vendaSuperficie,
          foregroundColor: ativa ? Colors.white : VendaCores.primary,
          alignment: Alignment.centerLeft,
          minimumSize: const Size(0, 36),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
          side: BorderSide(
            color: ativa ? VendaCores.primary : VendaCores.vendaBorda,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(forma.rotulo),
      ),
    );
  }
}
import 'package:flutter/material.dart';

import '../../core/ui/vendas/botao_finalizar_venda.dart';
import '../../core/ui/vendas/campo_forma_pagamento.dart';
import '../../core/ui/vendas/resumo_saldo_venda.dart';
import '../../core/ui/vendas/venda_cores.dart';

class TelaPagamento extends StatefulWidget {
  const TelaPagamento({
    super.key,
    required this.nomeCliente,
    required this.saldoEmCentavos,
    required this.totalEmCentavos,
  });

  final String nomeCliente;
  final int saldoEmCentavos;
  final int totalEmCentavos;

  @override
  State<TelaPagamento> createState() => _TelaPagamentoState();
}

class _TelaPagamentoState extends State<TelaPagamento> {
  FormaPagamento _pagamento = FormaPagamento.credito;

  @override
  Widget build(BuildContext context) {
    final usaCredito = _pagamento == FormaPagamento.credito;
    final diferenca = widget.saldoEmCentavos - widget.totalEmCentavos;
    final creditoInsuficiente = usaCredito && diferenca < 0;
    final podeFinalizar = widget.totalEmCentavos > 0 && !creditoInsuficiente;

    return Scaffold(
      backgroundColor: VendaCores.vendaFundo,
      appBar: AppBar(
        backgroundColor: VendaCores.vendaFundo,
        foregroundColor: VendaCores.primary,
        title: const Text(
          'Cantina Fácil',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Pagamento',
              style: TextStyle(
                color: VendaCores.vendaTexto,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Cliente: ${widget.nomeCliente}',
              style: const TextStyle(
                color: VendaCores.vendaTextoSecundario,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            ResumoSaldoVenda(
              saldoEmCentavos: widget.saldoEmCentavos,
              totalEmCentavos: widget.totalEmCentavos,
              usaCredito: usaCredito,
            ),
            const SizedBox(height: 12),
            CampoFormaPagamento(
              selecionada: _pagamento,
              onChanged: (forma) {
                setState(() => _pagamento = forma);
              },
            ),
            if (creditoInsuficiente)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text(
                  'Escolha outra forma de pagamento ou volte '
                      'para ajustar o carrinho.',
                  style: TextStyle(color: VendaCores.primary),
                ),
              ),
            const SizedBox(height: 12),
            BotaoFinalizarVenda(
              totalEmCentavos: widget.totalEmCentavos,
              onPressed: podeFinalizar
                  ? () {
                final saldoAposVenda =
                usaCredito ? diferenca : widget.saldoEmCentavos;

                Navigator.of(context).pop<int>(saldoAposVenda);
              }
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
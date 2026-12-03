import 'package:flutter/material.dart';

import 'venda_cores.dart';
import 'venda_moeda.dart';

class ResumoSaldoVenda extends StatelessWidget {
  const ResumoSaldoVenda({
    super.key,
    required this.saldoEmCentavos,
    required this.totalEmCentavos,
    required this.usaCredito,
  });

  final int saldoEmCentavos;
  final int totalEmCentavos;
  final bool usaCredito;

  @override
  Widget build(BuildContext context) {
    final diferenca = saldoEmCentavos - totalEmCentavos;
    final saldoSuficiente = diferenca >= 0;
    final corStatus =
    saldoSuficiente ? const Color(0xFF28643F) : VendaCores.primary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: VendaCores.vendaSuperficie,
        border: Border.all(color: VendaCores.vendaBorda),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Resumo da compra',
            style: TextStyle(
              color: VendaCores.vendaTexto,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _linhaValor('Saldo disponível na cantina', saldoEmCentavos),
          const SizedBox(height: 8),
          _linhaValor('Total da compra', totalEmCentavos),
          const Divider(color: VendaCores.vendaBorda, height: 24),
          if (usaCredito) ...[
            _linhaValor(
              saldoSuficiente ? 'Saldo restante' : 'Valor que falta',
              diferenca.abs(),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  saldoSuficiente
                      ? Icons.check_circle_outline
                      : Icons.error_outline,
                  color: corStatus,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    saldoSuficiente
                        ? 'Saldo suficiente para pagar com crédito.'
                        : 'Saldo insuficiente para pagar com crédito.',
                    style: TextStyle(
                      color: corStatus,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ] else
            _linhaValor('Saldo após a compra', saldoEmCentavos),
        ],
      ),
    );
  }

  Widget _linhaValor(String rotulo, int valorEmCentavos) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            rotulo,
            style: const TextStyle(color: VendaCores.vendaTexto),
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            formatarReais(valorEmCentavos),
            textAlign: TextAlign.end,
            style: const TextStyle(
              color: VendaCores.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
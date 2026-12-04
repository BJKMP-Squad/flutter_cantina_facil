import 'package:flutter/material.dart';

import '../../core/ui/vendas/botao_pagamento.dart';
import '../../core/ui/vendas/botao_trocar_cliente.dart';
import '../../core/ui/vendas/campo_busca_produto.dart';
import '../../core/ui/vendas/campo_carrinho.dart';
import '../../core/ui/vendas/selecao_produto.dart';
import '../../core/ui/vendas/seletor_quantidade.dart';
import '../../core/ui/vendas/venda_cores.dart';
import '../../core/ui/vendas/venda_moeda.dart';
import 'tela_pagamento.dart';

typedef _Produto = ({
String codigo,
String nome,
int valorEmCentavos,
});

class TelaVenda extends StatefulWidget {
  const TelaVenda({
    super.key,
    required this.nomeCliente,
    required this.turmaCliente,
    required this.saldoEmCentavos,
  });

  final String nomeCliente;
  final String turmaCliente;
  final int saldoEmCentavos;

  @override
  State<TelaVenda> createState() => _TelaVendaState();
}

class _TelaVendaState extends State<TelaVenda> {
  static const List<_Produto> _produtos = [
    (codigo: 'LAU001', nome: 'Água mineral', valorEmCentavos: 250),
    (codigo: 'LAU002', nome: 'Suco de uva', valorEmCentavos: 400),
    (codigo: 'LAN001', nome: 'Coxinha', valorEmCentavos: 650),
  ];

  final Map<String, int> _quantidades = {};
  String _busca = '';
  bool _abrindoPagamento = false;

  List<ItemCarrinho> get _itensCarrinho => [
    for (final produto in _produtos)
      if ((_quantidades[produto.codigo] ?? 0) > 0)
        ItemCarrinho(
          nome: produto.nome,
          quantidade: _quantidades[produto.codigo]!,
          valorUnitarioEmCentavos: produto.valorEmCentavos,
        ),
  ];

  int _calcularTotal(List<ItemCarrinho> itens) {
    return itens.fold<int>(
      0,
          (soma, item) => soma + item.subtotalEmCentavos,
    );
  }

  void _alterarQuantidade(String codigo, int quantidade) {
    setState(() {
      if (quantidade <= 0) {
        _quantidades.remove(codigo);
      } else {
        _quantidades[codigo] = quantidade;
      }
    });
  }

  Future<void> _abrirPagamento() async {
    if (_abrindoPagamento) return;

    final totalAtual = _calcularTotal(_itensCarrinho);
    if (totalAtual <= 0) return;

    FocusScope.of(context).unfocus();
    setState(() => _abrindoPagamento = true);

    final saldoAposVenda = await Navigator.of(context).push<int>(
      MaterialPageRoute<int>(
        builder: (_) => TelaPagamento(
          nomeCliente: widget.nomeCliente,
          saldoEmCentavos: widget.saldoEmCentavos,
          totalEmCentavos: totalAtual,
        ),
      ),
    );

    if (!mounted) return;

    if (saldoAposVenda == null) {
      setState(() => _abrindoPagamento = false);
      return;
    }

    Navigator.of(context).pop<int>(saldoAposVenda);
  }

  @override
  Widget build(BuildContext context) {
    final produtosVisiveis = _produtos.where(
          (produto) =>
      produto.nome.toLowerCase().contains(_busca) ||
          produto.codigo.toLowerCase().contains(_busca),
    );

    final itens = _itensCarrinho;
    final total = _calcularTotal(itens);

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
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Nova venda',
              style: TextStyle(
                color: VendaCores.vendaTexto,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _painelCliente(),
            const SizedBox(height: 12),
            _painel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Produtos',
                    style: TextStyle(
                      color: VendaCores.vendaTexto,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  CampoBuscaProduto(
                    onChanged: (texto) {
                      setState(() => _busca = texto.trim().toLowerCase());
                    },
                  ),
                  const SizedBox(height: 8),
                  if (produtosVisiveis.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        'Nenhum produto encontrado.',
                        style: TextStyle(
                          color: VendaCores.vendaTextoSecundario,
                        ),
                      ),
                    ),
                  for (final produto in produtosVisiveis)
                    _linhaProduto(produto),
                ],
              ),
            ),
            const SizedBox(height: 12),
            CampoCarrinho(itens: itens),
          ],
        ),
      ),
      bottomNavigationBar: Material(
        color: VendaCores.vendaSuperficie,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                    const SizedBox(width: 12),
                    Flexible(
                      child: Text(
                        formatarReais(total),
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                          color: VendaCores.primary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                BotaoPagamento(
                  onPressed: total <= 0 || _abrindoPagamento
                      ? null
                      : _abrirPagamento,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _painelCliente() {
    final nome = widget.nomeCliente.trim();

    return _painel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: VendaCores.primary,
                foregroundColor: Colors.white,
                child: Text(nome.isEmpty ? '?' : nome[0].toUpperCase()),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nome,
                      style: const TextStyle(
                        color: VendaCores.vendaTexto,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      widget.turmaCliente,
                      style: const TextStyle(
                        color: VendaCores.vendaTextoSecundario,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'Saldo disponível',
                      textAlign: TextAlign.end,
                      style: TextStyle(
                        color: VendaCores.vendaTextoSecundario,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      formatarReais(widget.saldoEmCentavos),
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        color: VendaCores.primary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(color: VendaCores.vendaBorda),
          BotaoTrocarCliente(
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  Widget _painel({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: VendaCores.vendaSuperficie,
        border: Border.all(color: VendaCores.vendaBorda),
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }

  Widget _linhaProduto(_Produto produto) {
    final quantidade = _quantidades[produto.codigo] ?? 0;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              SelecaoProduto(
                nome: produto.nome,
                selecionado: quantidade > 0,
                onChanged: (marcado) {
                  _alterarQuantidade(produto.codigo, marcado ? 1 : 0);
                },
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      produto.nome,
                      style: const TextStyle(
                        color: VendaCores.vendaTexto,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      produto.codigo,
                      style: const TextStyle(
                        color: VendaCores.vendaTextoSecundario,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      formatarReais(produto.valorEmCentavos),
                      style: const TextStyle(
                        color: VendaCores.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SeletorQuantidade(
                quantidade: quantidade,
                onChanged: (valor) {
                  _alterarQuantidade(produto.codigo, valor);
                },
              ),
            ],
          ),
        ),
        const Divider(color: VendaCores.vendaBorda, height: 1),
      ],
    );
  }
}
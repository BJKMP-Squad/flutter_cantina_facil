import 'package:flutter/material.dart';

import '../../core/ui/vendas/campo_busca_cliente.dart';
import '../../core/ui/vendas/venda_cores.dart';
import 'tela_venda.dart';

typedef _Cliente = ({
String nome,
String matricula,
String turma,
int saldoEmCentavos,
});

class TelaBuscaCliente extends StatefulWidget {
  const TelaBuscaCliente({super.key});

  @override
  State<TelaBuscaCliente> createState() => _TelaBuscaClienteState();
}

class _TelaBuscaClienteState extends State<TelaBuscaCliente> {
  static const List<_Cliente> _clientes = [
    (
    nome: 'Lucas Silva',
    matricula: '1001',
    turma: 'E.M. Girassol · 3º ano',
    saldoEmCentavos: 2850,
    ),
    (
    nome: 'Maria Souza',
    matricula: '1002',
    turma: 'E.M. Girassol · 4º ano',
    saldoEmCentavos: 1800,
    ),
    (
    nome: 'Pedro Santos',
    matricula: '1003',
    turma: 'E.M. Girassol · 5º ano',
    saldoEmCentavos: 750,
    ),
  ];

  final _buscaController = TextEditingController();
  final Map<String, int> _saldosAtualizados = {};
  String _busca = '';

  @override
  void dispose() {
    _buscaController.dispose();
    super.dispose();
  }

  Future<void> _abrirVenda(_Cliente cliente) async {
    FocusScope.of(context).unfocus();

    final saldo =
        _saldosAtualizados[cliente.matricula] ?? cliente.saldoEmCentavos;

    final saldoAposVenda = await Navigator.of(context).push<int>(
      MaterialPageRoute<int>(
        builder: (_) => TelaVenda(
          nomeCliente: cliente.nome,
          turmaCliente: cliente.turma,
          saldoEmCentavos: saldo,
        ),
      ),
    );

    if (!mounted || saldoAposVenda == null) return;

    _buscaController.clear();
    setState(() {
      _busca = '';
      _saldosAtualizados[cliente.matricula] = saldoAposVenda;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Venda de teste concluída.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final encontrados = _clientes.where(
          (cliente) =>
      cliente.nome.toLowerCase().contains(_busca) ||
          cliente.matricula.contains(_busca),
    );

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
              'Nova venda',
              style: TextStyle(
                color: VendaCores.vendaTexto,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              margin: EdgeInsets.zero,
              elevation: 0,
              color: VendaCores.vendaSuperficie,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: VendaCores.vendaBorda),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Cliente',
                      style: TextStyle(
                        color: VendaCores.vendaTexto,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    CampoBuscaCliente(
                      controller: _buscaController,
                      onChanged: (texto) {
                        setState(() => _busca = texto.trim().toLowerCase());
                      },
                    ),
                    if (_busca.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      if (encontrados.isEmpty)
                        const Text(
                          'Nenhum cliente encontrado.',
                          style: TextStyle(
                            color: VendaCores.vendaTextoSecundario,
                          ),
                        ),
                      for (final cliente in encontrados)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            tileColor: VendaCores.vendaFundo,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            leading: CircleAvatar(
                              backgroundColor: VendaCores.primary,
                              foregroundColor: Colors.white,
                              child: Text(cliente.nome[0]),
                            ),
                            title: Text(
                              cliente.nome,
                              style: const TextStyle(
                                color: VendaCores.vendaTexto,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              cliente.turma,
                              style: const TextStyle(
                                color: VendaCores.vendaTextoSecundario,
                              ),
                            ),
                            trailing: const Icon(
                              Icons.chevron_right,
                              color: VendaCores.primary,
                            ),
                            onTap: () => _abrirVenda(cliente),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
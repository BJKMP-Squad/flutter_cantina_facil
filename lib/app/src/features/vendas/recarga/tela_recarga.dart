import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_cantina_facil/app/src/core/ui/app_colors.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/vendas/app_botao_contorno.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/vendas/app_estados.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/vendas/app_tela_interna.dart';
import 'package:flutter_cantina_facil/app/src/core/utils/formatadores.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/recarga/aluno_carteira.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/recarga/recarga_repository.dart';

class TelaRecarga extends StatefulWidget {
  final RecargaRepository repository;

  const TelaRecarga({super.key, required this.repository});

  @override
  State<TelaRecarga> createState() => _TelaRecargaState();
}

class _TelaRecargaState extends State<TelaRecarga> {
  late Future<List<AlunoCarteira>> _futuro;

  @override
  void initState() {
    super.initState();
    _futuro = widget.repository.listarAlunos();
  }

  void _recarregar() =>
      setState(() => _futuro = widget.repository.listarAlunos());

  Future<void> _abrirRecarga(AlunoCarteira aluno) async {
    final valor = await showDialog<double>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _DialogRecarga(aluno: aluno, repository: widget.repository),
    );
    if (valor == null || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Recarga de ${formatarMoeda(valor)} para ${aluno.nome}.'),
      ),
    );
    _recarregar();
  }

  @override
  Widget build(BuildContext context) {
    return AppTelaInterna(
      titulo: 'Recarga de carteira',
      subtitulo: 'Escolha o aluno e informe o valor recebido no balcão.',
      child: FutureBuilder<List<AlunoCarteira>>(
        future: _futuro,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const AppCarregando();
          }
          if (snapshot.hasError) {
            return AppEstadoErro(onTentarNovamente: _recarregar);
          }
          final alunos = snapshot.data ?? const <AlunoCarteira>[];
          if (alunos.isEmpty) {
            return const AppEstadoVazio(
              icone: Icons.account_balance_wallet_outlined,
              mensagem: 'Nenhum aluno encontrado.',
            );
          }
          return ListView.separated(
            itemCount: alunos.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (_, i) {
              final a = alunos[i];
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            a.nome,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: AppColors.text,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Saldo: ${formatarMoeda(a.saldo)}',
                            style: TextStyle(
                                fontSize: 15,
                                color: AppColors.text.withOpacity(0.8)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    AppBotaoContorno(
                      text: 'Recarregar',
                      onPressed: () => _abrirRecarga(a),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// Pede o valor e chama o serviço real. Fecha devolvendo o valor recarregado
/// (ou null se o usuário cancelar / a operação falhar).
class _DialogRecarga extends StatefulWidget {
  final AlunoCarteira aluno;
  final RecargaRepository repository;

  const _DialogRecarga({required this.aluno, required this.repository});

  @override
  State<_DialogRecarga> createState() => _DialogRecargaState();
}

class _DialogRecargaState extends State<_DialogRecarga> {
  final _controller = TextEditingController();
  bool _enviando = false;
  String? _erro;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _confirmar() async {
    final valor = parseValor(_controller.text);
    if (valor == null || valor <= 0) {
      setState(() => _erro = 'Informe um valor maior que zero.');
      return;
    }
    setState(() {
      _enviando = true;
      _erro = null;
    });
    try {
      await widget.repository.recarregar(alunoId: widget.aluno.id, valor: valor);
      if (!mounted) return;
      Navigator.of(context).pop(valor);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _enviando = false;
        _erro = 'Não foi possível realizar a recarga. Tente novamente.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      title: Text(
        widget.aluno.nome,
        style: const TextStyle(
            color: AppColors.primary, fontWeight: FontWeight.w700),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Saldo atual: ${formatarMoeda(widget.aluno.saldo)}'),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            autofocus: true,
            enabled: !_enviando,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9,\.]')),
            ],
            decoration: InputDecoration(
              labelText: 'Valor recebido',
              prefixText: 'R\$ ',
              hintText: '0,00',
              errorText: _erro,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _enviando ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: _enviando ? null : _confirmar,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
          child: _enviando
              ? const SizedBox(
            height: 18,
            width: 18,
            child: CircularProgressIndicator(
                strokeWidth: 2, color: Colors.white),
          )
              : const Text('Confirmar'),
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';

import 'package:flutter_cantina_facil/app/src/core/ui/app_button.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/app_colors.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/vendas/app_estados.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/vendas/app_tela_interna.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/unidade/unidade.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/unidade/unidade_controller.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/unidade/unidade_repository.dart';

class TelaSelecaoUnidade extends StatefulWidget {
  final UnidadeRepository repository;

  const TelaSelecaoUnidade({super.key, required this.repository});

  @override
  State<TelaSelecaoUnidade> createState() => _TelaSelecaoUnidadeState();
}

class _TelaSelecaoUnidadeState extends State<TelaSelecaoUnidade> {
  late Future<List<Unidade>> _futuro;
  Unidade? _escolhida = UnidadeController.instance.selecionada;

  @override
  void initState() {
    super.initState();
    _futuro = widget.repository.listar();
  }

  void _recarregar() => setState(() => _futuro = widget.repository.listar());

  void _confirmar() {
    final unidade = _escolhida;
    if (unidade == null) return;
    UnidadeController.instance.selecionar(unidade);
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return AppTelaInterna(
      titulo: 'Unidade de trabalho',
      subtitulo: 'Escolha a unidade em que você vai trabalhar.',
      child: Column(
        children: [
          Expanded(
            child: FutureBuilder<List<Unidade>>(
              future: _futuro,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const AppCarregando();
                }
                if (snapshot.hasError) {
                  return AppEstadoErro(onTentarNovamente: _recarregar);
                }
                final unidades = snapshot.data ?? const <Unidade>[];
                if (unidades.isEmpty) {
                  return const AppEstadoVazio(
                    icone: Icons.store_outlined,
                    mensagem: 'Nenhuma unidade disponível.',
                  );
                }
                return ListView.separated(
                  itemCount: unidades.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) {
                    final u = unidades[i];
                    final selecionada = u == _escolhida;
                    return Material(
                      color: AppColors.surface,
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(
                          color: selecionada
                              ? AppColors.primary
                              : AppColors.cardBorder,
                          width: selecionada ? 2 : 1,
                        ),
                      ),
                      child: InkWell(
                        onTap: () => setState(() => _escolhida = u),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppColors.chip,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.store_rounded,
                                    color: AppColors.primary),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      u.nome,
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.text,
                                      ),
                                    ),
                                    if (u.endereco != null)
                                      Text(
                                        u.endereco!,
                                        style: const TextStyle(
                                            color: AppColors.hint),
                                      ),
                                  ],
                                ),
                              ),
                              Icon(
                                selecionada
                                    ? Icons.check_circle
                                    : Icons.radio_button_unchecked,
                                color: selecionada
                                    ? AppColors.primary
                                    : AppColors.hint,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          AppButton(
            text: 'Confirmar unidade',
            onPressed: _escolhida == null ? null : _confirmar,
          ),
        ],
      ),
    );
  }
}

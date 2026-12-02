import 'package:flutter/material.dart';

import '../../../../../core/ui/responsavel/campo_rotulado_card.dart';
import '../../../../../core/ui/responsavel/responsavel_palette.dart';
import '../../domain/models/dependente_cadastro_model.dart';

class EditarDependentePage extends StatefulWidget {
  const EditarDependentePage({super.key, required this.dependente});

  final DependenteCadastroModel dependente;

  @override
  State<EditarDependentePage> createState() => _EditarDependentePageState();
}

class _EditarDependentePageState extends State<EditarDependentePage> {
  static const List<String> _instituicoes = ['E.M. Girassol', 'Colégio Sol'];

  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  late final TextEditingController _nome =
      TextEditingController(text: widget.dependente.nome);
  late final TextEditingController _turma =
      TextEditingController(text: widget.dependente.anoTurma);
  late String _instituicao = widget.dependente.instituicao;

  List<String> get _opcoes => _instituicoes.contains(_instituicao)
      ? _instituicoes
      : [..._instituicoes, _instituicao];

  @override
  void initState() {
    super.initState();
    _nome.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _nome.dispose();
    _turma.dispose();
    super.dispose();
  }

  String? _obrigatorio(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Campo obrigatório' : null;

  void _salvar() {
    if (!_form.currentState!.validate()) return;
    Navigator.of(context).pop(widget.dependente.copyWith(
      nome: _nome.text.trim(),
      instituicao: _instituicao,
      anoTurma: _turma.text.trim(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final DependenteCadastroModel d = widget.dependente;
    final String nomeAtual =
        _nome.text.trim().isEmpty ? d.nome : _nome.text.trim();
    return FormPageScaffold(
      titulo: 'Editar dependente',
      subtitulo: 'Atualize os dados cadastrais de ${d.nome}.',
      onSalvar: _salvar,
      children: [
        Form(
          key: _form,
          child: CardCreme(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  AvatarInicial(nomeAtual[0].toUpperCase(), tamanho: 52),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(nomeAtual,
                          style: rpText(context, size: 18, weight: FontWeight.w800)),
                      Text('Dependente',
                          style: rpText(context, size: 14, color: RP.muted)),
                    ],
                  ),
                ]),
                const RotuloCampo('Nome do dependente'),
                TextFormField(
                  controller: _nome,
                  validator: _obrigatorio,
                  textCapitalization: TextCapitalization.words,
                  style: rpText(context, size: 15),
                  decoration: rpInput(),
                ),
                const RotuloCampo('Instituição'),
                DropdownButtonFormField<String>(
                  value: _instituicao,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down, color: RP.wine),
                  dropdownColor: RP.card,
                  decoration: rpInput(),
                  items: [
                    for (final i in _opcoes)
                      DropdownMenuItem(
                          value: i,
                          child: Text(i, style: rpText(context, size: 15)))
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _instituicao = v);
                  },
                ),
                const RotuloCampo('Ano / Turma'),
                TextFormField(
                  controller: _turma,
                  validator: _obrigatorio,
                  style: rpText(context, size: 15),
                  decoration: rpInput(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        CardCreme(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(
                  child: Text('Situação do dependente',
                      style: rpText(context, size: 15, weight: FontWeight.w800)),
                ),
                StatusBadge(
                    texto: d.ativo ? 'Ativo' : 'Inativo', saldoBaixo: !d.ativo),
              ]),
              const SizedBox(height: 10),
              Text('A situação é apenas informativa e não pode ser alterada neste formulário.',
                  style: rpText(context, size: 14, color: RP.muted)),
            ],
          ),
        ),
      ],
    );
  }
}

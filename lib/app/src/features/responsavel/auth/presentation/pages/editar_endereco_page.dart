import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../core/ui/responsavel/campo_rotulado_card.dart';
import '../../../../../core/ui/responsavel/responsavel_palette.dart';
import '../../domain/models/endereco_model.dart';

class EditarEnderecoPage extends StatefulWidget {
  const EditarEnderecoPage({super.key, required this.endereco});

  final EnderecoModel endereco;

  @override
  State<EditarEnderecoPage> createState() => _EditarEnderecoPageState();
}

class _EditarEnderecoPageState extends State<EditarEnderecoPage> {
  static const List<String> _estados = [
    'Acre', 'Alagoas', 'Amapá', 'Amazonas', 'Bahia', 'Ceará', 'Distrito Federal',
    'Espírito Santo', 'Goiás', 'Maranhão', 'Mato Grosso', 'Mato Grosso do Sul',
    'Minas Gerais', 'Pará', 'Paraíba', 'Paraná', 'Pernambuco', 'Piauí',
    'Rio de Janeiro', 'Rio Grande do Norte', 'Rio Grande do Sul', 'Rondônia',
    'Roraima', 'Santa Catarina', 'São Paulo', 'Sergipe', 'Tocantins',
  ];

  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  late final TextEditingController _logradouro =
      TextEditingController(text: widget.endereco.logradouro);
  late final TextEditingController _bairro =
      TextEditingController(text: widget.endereco.bairro);
  late final TextEditingController _cep =
      TextEditingController(text: widget.endereco.cep);
  late final TextEditingController _cidade =
      TextEditingController(text: widget.endereco.cidade);
  late final TextEditingController _complemento =
      TextEditingController(text: widget.endereco.complemento);
  late String _estado = _estados.contains(widget.endereco.estado)
      ? widget.endereco.estado
      : 'São Paulo';

  @override
  void dispose() {
    _logradouro.dispose();
    _bairro.dispose();
    _cep.dispose();
    _cidade.dispose();
    _complemento.dispose();
    super.dispose();
  }

  String? _obrigatorio(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Campo obrigatório' : null;

  String? _validaCep(String? v) {
    final String d = (v ?? '').replaceAll(RegExp(r'\D'), '');
    return d.length == 8 ? null : 'CEP inválido';
  }

  void _salvar() {
    if (!_form.currentState!.validate()) return;
    final String d = _cep.text.replaceAll(RegExp(r'\D'), '');
    Navigator.of(context).pop(widget.endereco.copyWith(
      logradouro: _logradouro.text.trim(),
      bairro: _bairro.text.trim(),
      cep: '${d.substring(0, 5)}-${d.substring(5)}',
      cidade: _cidade.text.trim(),
      estado: _estado,
      complemento: _complemento.text.trim(),
    ));
  }

  Widget _campo(String rotulo, TextEditingController c,
      {String? Function(String?)? validator,
      String? hint,
      TextInputType? tipo,
      List<TextInputFormatter>? formatters,
      int? maxLength}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RotuloCampo(rotulo),
        TextFormField(
          controller: c,
          validator: validator,
          keyboardType: tipo,
          inputFormatters: formatters,
          maxLength: maxLength,
          style: rpText(context, size: 15),
          decoration: rpInput(hint: hint),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return FormPageScaffold(
      titulo: 'Editar endereço',
      subtitulo: 'Revise e atualize seu endereço cadastrado.',
      onSalvar: _salvar,
      children: [
        Form(
          key: _form,
          child: CardCreme(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  const Icon(Icons.location_on_outlined, color: RP.wine),
                  const SizedBox(width: 10),
                  Text('Endereço',
                      style: rpText(context, size: 17, weight: FontWeight.w800)),
                ]),
                _campo('Logradouro', _logradouro, validator: _obrigatorio),
                _campo('Bairro', _bairro, validator: _obrigatorio),
                _campo('CEP', _cep,
                    validator: _validaCep,
                    tipo: TextInputType.number,
                    maxLength: 9,
                    formatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9\-]'))
                    ]),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                        child: _campo('Cidade', _cidade, validator: _obrigatorio)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const RotuloCampo('Estado'),
                          DropdownButtonFormField<String>(
                            value: _estado,
                            isExpanded: true,
                            icon: const Icon(Icons.keyboard_arrow_down,
                                color: RP.wine),
                            dropdownColor: RP.card,
                            decoration: rpInput(),
                            items: [
                              for (final e in _estados)
                                DropdownMenuItem(
                                    value: e,
                                    child: Text(e,
                                        overflow: TextOverflow.ellipsis,
                                        style: rpText(context, size: 15)))
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _estado = v);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                _campo('Complemento (opcional)', _complemento,
                    hint: 'Informe, se houver'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

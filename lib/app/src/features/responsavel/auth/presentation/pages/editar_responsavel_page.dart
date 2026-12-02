import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../core/ui/responsavel/campo_rotulado_card.dart';
import '../../../../../core/ui/responsavel/responsavel_palette.dart';
import '../../domain/models/perfil_responsavel_model.dart';

class EditarResponsavelPage extends StatefulWidget {
  const EditarResponsavelPage({super.key, required this.perfil});

  final PerfilResponsavelModel perfil;

  @override
  State<EditarResponsavelPage> createState() => _EditarResponsavelPageState();
}

class _EditarResponsavelPageState extends State<EditarResponsavelPage> {
  static const List<String> _tipos = ['WhatsApp', 'Celular', 'Fixo', 'Comercial'];

  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  late final TextEditingController _nome =
      TextEditingController(text: widget.perfil.nome);
  late final TextEditingController _tel1 =
      TextEditingController(text: widget.perfil.telefonePrincipal);
  late final TextEditingController _contato =
      TextEditingController(text: widget.perfil.contatoAlternativo);
  late final TextEditingController _tel2 =
      TextEditingController(text: widget.perfil.telefoneAlternativo);
  late String _tipo1 = widget.perfil.tipoTelefonePrincipal;
  late String _tipo2 = widget.perfil.tipoTelefoneAlternativo;

  @override
  void dispose() {
    _nome.dispose();
    _tel1.dispose();
    _contato.dispose();
    _tel2.dispose();
    super.dispose();
  }

  String? _obrigatorio(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Campo obrigatório' : null;

  void _salvar() {
    if (!_form.currentState!.validate()) return;
    Navigator.of(context).pop(widget.perfil.copyWith(
      nome: _nome.text.trim(),
      telefonePrincipal: _tel1.text.trim(),
      tipoTelefonePrincipal: _tipo1,
      contatoAlternativo: _contato.text.trim(),
      telefoneAlternativo: _tel2.text.trim(),
      tipoTelefoneAlternativo: _tipo2,
    ));
  }

  Widget _telefone(String rotulo, TextEditingController c, String tipo,
      ValueChanged<String> onTipo) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RotuloCampo(rotulo),
        TextFormField(
          controller: c,
          keyboardType: TextInputType.phone,
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9()\- ]'))],
          validator: _obrigatorio,
          style: rpText(context, size: 15),
          decoration: rpInput(),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: tipo,
          icon: const Icon(Icons.keyboard_arrow_down, color: RP.wine),
          decoration: rpInput(),
          dropdownColor: RP.card,
          items: [
            for (final t in _tipos)
              DropdownMenuItem(
                  value: t,
                  child: Text(t, style: rpText(context, size: 14, color: RP.muted)))
          ],
          onChanged: (v) {
            if (v != null) setState(() => onTipo(v));
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return FormPageScaffold(
      titulo: 'Editar responsável',
      subtitulo: 'Atualize os nomes e telefones de contato.',
      onSalvar: _salvar,
      children: [
        Form(
          key: _form,
          child: CardCreme(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  const Icon(Icons.person_outline, color: RP.wine),
                  const SizedBox(width: 10),
                  Text('Dados do responsável',
                      style: rpText(context, size: 17, weight: FontWeight.w800)),
                ]),
                const RotuloCampo('Responsável'),
                TextFormField(
                  controller: _nome,
                  validator: _obrigatorio,
                  textCapitalization: TextCapitalization.words,
                  style: rpText(context, size: 15),
                  decoration: rpInput(),
                ),
                _telefone('Telefone principal', _tel1, _tipo1, (v) => _tipo1 = v),
                const RotuloCampo('Contato alternativo'),
                TextFormField(
                  controller: _contato,
                  textCapitalization: TextCapitalization.words,
                  style: rpText(context, size: 15),
                  decoration: rpInput(),
                ),
                _telefone('Telefone alternativo', _tel2, _tipo2, (v) => _tipo2 = v),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

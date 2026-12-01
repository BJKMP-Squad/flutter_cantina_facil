import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/experimental/mutation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/formatters/input_formatter.dart';
import '../../domain/entities/endereco.dart';
import '../../domain/entities/responsavel.dart';
import '../mutations/perfil_mutations.dart';
import '../validators/perfil_form_validator.dart';
import '../view_models/perfil_form_data.dart';

/// Bottom sheet de edição de responsável e endereço.
///
/// A validação acontece em `validarPerfil`, sobre `Validatorless`; telefone e
/// CEP são normalizados para dígitos antes de montar o input da RPC.
class PerfilEditSheet extends ConsumerStatefulWidget {
  const PerfilEditSheet({
    super.key,
    required this.responsavel,
    this.titulo = 'Editar dados',
  });

  final Responsavel responsavel;
  final String titulo;

  @override
  ConsumerState<PerfilEditSheet> createState() => _PerfilEditSheetState();
}

class _PerfilEditSheetState extends ConsumerState<PerfilEditSheet> {
  late final TextEditingController _nome;
  late final TextEditingController _celular;
  late final TextEditingController _contatoNome;
  late final TextEditingController _contatoCelular;
  late final TextEditingController _logradouro;
  late final TextEditingController _numero;
  late final TextEditingController _complemento;
  late final TextEditingController _bairro;
  late final TextEditingController _cep;
  late final TextEditingController _cidade;
  late final TextEditingController _estado;

  Map<String, String> _erros = const {};

  @override
  void initState() {
    super.initState();
    final responsavel = widget.responsavel;
    final endereco = responsavel.endereco;

    _nome = TextEditingController(text: responsavel.nome);
    _celular = TextEditingController(
      text: formatarTelefone(responsavel.celular ?? ''),
    );
    _contatoNome = TextEditingController(
      text: responsavel.contatoAlternativoNome ?? '',
    );
    _contatoCelular = TextEditingController(
      text: formatarTelefone(responsavel.contatoAlternativoCelular ?? ''),
    );
    _logradouro = TextEditingController(text: endereco?.logradouro ?? '');
    _numero = TextEditingController(text: endereco?.numero ?? '');
    _complemento = TextEditingController(text: endereco?.complemento ?? '');
    _bairro = TextEditingController(text: endereco?.bairro ?? '');
    _cep = TextEditingController(text: formatarCep(endereco?.cep ?? ''));
    _cidade = TextEditingController(text: endereco?.cidade ?? '');
    _estado = TextEditingController(text: endereco?.estado ?? '');
  }

  @override
  void dispose() {
    _nome.dispose();
    _celular.dispose();
    _contatoNome.dispose();
    _contatoCelular.dispose();
    _logradouro.dispose();
    _numero.dispose();
    _complemento.dispose();
    _bairro.dispose();
    _cep.dispose();
    _cidade.dispose();
    _estado.dispose();
    super.dispose();
  }

  PerfilFormData _formData() {
    final cep = somenteDigitos(_cep.text);
    return PerfilFormData(
      nome: _nome.text,
      celular: somenteDigitos(_celular.text),
      contatoAlternativoNome: _textoOuNulo(_contatoNome),
      contatoAlternativoCelular: somenteDigitos(_contatoCelular.text),
      endereco: Endereco(
        logradouro: _textoOuNulo(_logradouro),
        numero: _textoOuNulo(_numero),
        complemento: _textoOuNulo(_complemento),
        bairro: _textoOuNulo(_bairro),
        cep: cep.isEmpty ? null : cep,
        cidade: _textoOuNulo(_cidade),
        estado: _textoOuNulo(_estado)?.toUpperCase(),
      ),
    );
  }

  String? _textoOuNulo(TextEditingController controller) {
    final texto = controller.text.trim();
    return texto.isEmpty ? null : texto;
  }

  Future<void> _salvar() async {
    FocusScope.of(context).unfocus();

    final form = _formData();
    final erros = validarPerfil(form);
    setState(() => _erros = erros);
    if (erros.isNotEmpty) return;

    final salvo = await salvarPerfil(ref, form.toInput());
    if (!mounted) return;
    if (salvo != null) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final estado = ref.watch(salvarPerfilMutation);
    final salvando = estado.isPending;
    final erro = switch (estado) {
      MutationError(:final error) => failureFrom(error).message,
      _ => null,
    };

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screen,
          AppSpacing.sm,
          AppSpacing.screen,
          AppSpacing.screen,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(widget.titulo, style: theme.textTheme.titleLarge),
                ),
                IconButton(
                  tooltip: 'Fechar',
                  onPressed: salvando
                      ? null
                      : () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            _CampoTexto(
              fieldKey: const ValueKey('perfil-nome'),
              controller: _nome,
              label: 'Nome',
              textoCapitalizado: true,
              erro: _erros['nome'],
            ),
            _CampoTexto(
              fieldKey: const ValueKey('perfil-celular'),
              controller: _celular,
              label: 'Celular',
              keyboardType: TextInputType.phone,
              erro: _erros['celular'],
            ),
            _CampoTexto(
              controller: _contatoNome,
              label: 'Contato alternativo (nome)',
              textoCapitalizado: true,
            ),
            _CampoTexto(
              fieldKey: const ValueKey('perfil-contato-celular'),
              controller: _contatoCelular,
              label: 'Contato alternativo (celular)',
              keyboardType: TextInputType.phone,
              erro: _erros['contatoAlternativoCelular'],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text('Endereço', style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            _CampoTexto(controller: _logradouro, label: 'Logradouro'),
            _CampoTexto(
              controller: _numero,
              label: 'Número',
              keyboardType: TextInputType.number,
            ),
            _CampoTexto(controller: _complemento, label: 'Complemento'),
            _CampoTexto(controller: _bairro, label: 'Bairro'),
            _CampoTexto(
              fieldKey: const ValueKey('perfil-cep'),
              controller: _cep,
              label: 'CEP',
              keyboardType: TextInputType.number,
              erro: _erros['cep'],
            ),
            _CampoTexto(controller: _cidade, label: 'Cidade'),
            _CampoTexto(
              fieldKey: const ValueKey('perfil-estado'),
              controller: _estado,
              label: 'UF',
              maxLength: 2,
              erro: _erros['estado'],
            ),
            if (erro != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                erro,
                style: theme.textTheme.bodySmall?.copyWith(color: colors.error),
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            FilledButton(
              onPressed: salvando ? null : _salvar,
              child: salvando
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Salvar alterações'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CampoTexto extends StatelessWidget {
  const _CampoTexto({
    required this.controller,
    required this.label,
    this.fieldKey,
    this.keyboardType,
    this.erro,
    this.maxLength,
    this.textoCapitalizado = false,
  });

  final TextEditingController controller;
  final String label;
  final Key? fieldKey;
  final TextInputType? keyboardType;
  final String? erro;
  final int? maxLength;
  final bool textoCapitalizado;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.inline),
      child: TextField(
        key: fieldKey,
        controller: controller,
        keyboardType: keyboardType,
        maxLength: maxLength,
        textCapitalization: textoCapitalizado
            ? TextCapitalization.words
            : TextCapitalization.none,
        decoration: InputDecoration(
          labelText: label,
          errorText: erro,
          counterText: '',
        ),
      ),
    );
  }
}

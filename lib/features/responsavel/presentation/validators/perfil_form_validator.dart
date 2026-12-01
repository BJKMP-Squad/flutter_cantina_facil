import '../../../../core/formatters/input_formatter.dart';
import '../view_models/perfil_form_data.dart';
import 'form_validators.dart';

/// Valida o formulário de perfil e devolve um mapa campo → mensagem.
///
/// Telefones e CEP são normalizados antes de chegar ao `Validatorless`, que
/// espera a máscara brasileira.
Map<String, String> validarPerfil(PerfilFormData form) {
  final erros = <String, String>{};

  void adicionar(String campo, String? mensagem) {
    if (mensagem != null) erros[campo] = mensagem;
  }

  adicionar('nome', nomeValidator()(form.nome));
  adicionar('celular', telefoneValidator()(formatarTelefone(form.celular)));
  adicionar(
    'contatoAlternativoCelular',
    telefoneOpcionalValidator()(
      formatarTelefone(form.contatoAlternativoCelular ?? ''),
    ),
  );
  adicionar('cep', cepOpcionalValidator()(form.endereco?.cep));
  adicionar('estado', ufOpcionalValidator()(form.endereco?.estado));

  return erros;
}

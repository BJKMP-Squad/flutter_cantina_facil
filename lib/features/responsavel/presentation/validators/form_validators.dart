import 'package:validatorless/validatorless.dart';

/// Validadores de formulário construídos sobre `Validatorless`.
///
/// Ficam na apresentação porque o pacote depende de Flutter; o domínio
/// continua puro (`domain/validators/historico_validators.dart`).
///
/// Os validadores recebem valores já normalizados quando a regra precisa
/// ignorar espaços ou máscara — `phone` e `cep` do `Validatorless` esperam,
/// respectivamente, `(99) 99999-9999` e `12345-678`.
typedef CampoValidator = String? Function(String?);

CampoValidator nomeValidator() {
  final validar = Validatorless.multiple([
    Validatorless.required('Informe o nome.'),
    Validatorless.between(2, 120, 'O nome deve ter entre 2 e 120 caracteres.'),
  ]);
  return (valor) => validar(valor?.trim());
}

/// Telefone obrigatório, com DDD, em formato `(99) 99999-9999` ou
/// `(99) 9999-9999`.
CampoValidator telefoneValidator() => (valor) {
  final texto = valor?.trim() ?? '';
  if (texto.isEmpty) return 'Informe o telefone.';
  return Validatorless.phone('Informe um telefone com DDD (10 ou 11 dígitos).')(
    texto,
  );
};

/// Telefone opcional: vazio passa, mas qualquer valor precisa ser válido.
CampoValidator telefoneOpcionalValidator() => (valor) {
  final texto = valor?.trim() ?? '';
  if (texto.isEmpty) return null;
  return Validatorless.phone('Informe um telefone com DDD (10 ou 11 dígitos).')(
    texto,
  );
};

/// CEP opcional: vazio passa; com valor, aceita `12345678` ou `12345-678`.
CampoValidator cepOpcionalValidator() {
  final validar = Validatorless.cep('Informe um CEP com 8 dígitos.');
  return (valor) {
    final texto = valor?.trim() ?? '';
    if (texto.isEmpty) return null;
    return validar(texto);
  };
}

/// UF opcional, com exatamente duas letras.
CampoValidator ufOpcionalValidator() {
  final validar = Validatorless.regex(
    RegExp(r'^[A-Za-z]{2}$'),
    'Use a sigla do estado com 2 letras.',
  );
  return (valor) {
    final texto = valor?.trim() ?? '';
    if (texto.isEmpty) return null;
    return validar(texto);
  };
}

CampoValidator serieValidator() {
  final validar = Validatorless.multiple([
    Validatorless.required('Informe a série.'),
    Validatorless.max(60, 'A série deve ter no máximo 60 caracteres.'),
  ]);
  return (valor) => validar(valor?.trim());
}

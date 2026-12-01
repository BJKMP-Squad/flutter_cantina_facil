/// Máscaras de entrada para telefone e CEP.
///
/// São funções puras: devolvem o texto aparado quando não reconhecem o formato,
/// para que o campo nunca perca o que o usuário digitou.
library;

/// Mantém apenas os dígitos de [value].
///
/// O banco guarda telefone e CEP sem máscara; os formulários usam esta função
/// antes de montar o payload.
String somenteDigitos(String value) => value.replaceAll(RegExp(r'\D'), '');

/// `11912345678` → `(11) 91234-5678`; `1134567890` → `(11) 3456-7890`.
String formatarTelefone(String value) {
  final digitos = somenteDigitos(value);
  return switch (digitos.length) {
    11 =>
      '(${digitos.substring(0, 2)}) '
          '${digitos.substring(2, 7)}-${digitos.substring(7)}',
    10 =>
      '(${digitos.substring(0, 2)}) '
          '${digitos.substring(2, 6)}-${digitos.substring(6)}',
    _ => value.trim(),
  };
}

/// `01001000` → `01001-000`.
String formatarCep(String value) {
  final digitos = somenteDigitos(value);
  if (digitos.length != 8) return value.trim();
  return '${digitos.substring(0, 5)}-${digitos.substring(5)}';
}

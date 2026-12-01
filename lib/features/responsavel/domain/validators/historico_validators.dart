/// Invariantes do período do histórico.
///
/// O domínio não importa Flutter nem `validatorless`: as validações de
/// formulário ficam em `presentation/validators/`. Aqui fica só a regra que
/// protege o value object.
library;

/// As duas datas são opcionais, mas andam juntas e em ordem.
String? validarPeriodo(DateTime? inicio, DateTime? fim) {
  if (inicio == null && fim == null) return null;
  if (inicio == null || fim == null) {
    return 'Informe o início e o fim do período.';
  }
  if (_somenteData(inicio).isAfter(_somenteData(fim))) {
    return 'A data inicial não pode ser depois da final.';
  }
  return null;
}

DateTime _somenteData(DateTime value) =>
    DateTime(value.year, value.month, value.day);

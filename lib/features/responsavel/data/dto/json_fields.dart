import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/money.dart';

/// Leitura tolerante do payload do PostgREST.
///
/// `numeric` pode chegar como `int`, `double` ou `String` dependendo da
/// configuração; campos opcionais podem vir `null` ou ausentes.
String? texto(Map<String, dynamic> map, String chave) {
  final valor = map[chave];
  if (valor == null) return null;
  final texto = valor.toString().trim();
  return texto.isEmpty ? null : texto;
}

String textoOuVazio(Map<String, dynamic> map, String chave) =>
    texto(map, chave) ?? '';

int inteiro(Map<String, dynamic> map, String chave, {int padrao = 0}) {
  final valor = map[chave];
  if (valor is int) return valor;
  if (valor is num) return valor.toInt();
  return int.tryParse(valor?.toString() ?? '') ?? padrao;
}

bool booleano(Map<String, dynamic> map, String chave, {bool padrao = false}) {
  final valor = map[chave];
  if (valor is bool) return valor;
  return padrao;
}

Money dinheiro(Map<String, dynamic> map, String chave) {
  final valor = map[chave];
  if (valor == null) return Money.zero;
  if (valor is num) return Money.fromReais(valor);
  return Money.parse(valor.toString());
}

DateTime? dataHoraJson(Map<String, dynamic> map, String chave) {
  final valor = map[chave];
  if (valor == null) return null;
  if (valor is DateTime) return valor;
  return DateTime.tryParse(valor.toString());
}

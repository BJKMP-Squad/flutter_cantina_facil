import 'package:intl/intl.dart';

/// Formata um valor em centavos como moeda brasileira (`R$ 1.234,56`).
///
/// Usa aritmética inteira: nenhum valor monetário passa por `double`.
String formatBrl(int centavos) {
  final negativo = centavos < 0;
  final absoluto = centavos.abs();
  final reais = absoluto ~/ 100;
  final resto = absoluto % 100;

  final corpo = '${_milhar.format(reais)},${resto.toString().padLeft(2, '0')}';
  return '${negativo ? '-' : ''}R\$ $corpo';
}

final NumberFormat _milhar = NumberFormat.decimalPattern('pt_BR');

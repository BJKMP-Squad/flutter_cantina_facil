import 'package:flutter_cantina_facil/app/src/utils/responsavel/currency_formatter.dart';

import 'currency_formatter.dart';

/// Fachada de formatação do módulo Responsável.
/// A parte de moeda delega ao `currency_formatter.dart` (que não é alterado);
/// aqui ficam apenas datas e textos.
class Formatters {
  Formatters._();

  // --- Moeda (delega ao currency_formatter.dart) ---

  /// 87 -> "R$ 87,00" | 1234.5 -> "R$ 1.234,50"
  static String moeda(double valor) => formatarReal(valor);

  /// 50 -> "R$ 50"
  static String moedaInteira(double valor) => formatarRealInteiro(valor);

  /// Progresso do saldo em relação à meta (0.0 a 1.0).
  static double progressoMeta(double saldo, double meta) =>
      calcularProgressoMeta(saldo, meta);

  // --- Datas ---

  static String _dois(int n) => n.toString().padLeft(2, '0');

  /// "28/03/25"
  static String dataCurta(DateTime d) =>
      '${_dois(d.day)}/${_dois(d.month)}/${_dois(d.year % 100)}';

  /// "01/11/2026"
  static String dataCompleta(DateTime d) =>
      '${_dois(d.day)}/${_dois(d.month)}/${d.year}';

  // --- Textos ---

  static String primeiroNome(String nome) => nome.trim().split(' ').first;

  static String unidades(int q) => q == 1 ? '1 unidade' : '$q unidades';
}
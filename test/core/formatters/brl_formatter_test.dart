import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_cantina_facil/core/formatters/brl_formatter.dart';

void main() {
  group('formatBrl', () {
    test('formata zero', () {
      expect(formatBrl(0), r'R$ 0,00');
    });

    test('formata centavos com duas casas', () {
      expect(formatBrl(5), r'R$ 0,05');
      expect(formatBrl(2850), r'R$ 28,50');
      expect(formatBrl(1350), r'R$ 13,50');
    });

    test('usa ponto como separador de milhar', () {
      expect(formatBrl(123456), r'R$ 1.234,56');
      expect(formatBrl(100000000), r'R$ 1.000.000,00');
    });

    test('formata valores negativos com sinal antes do símbolo', () {
      expect(formatBrl(-1350), r'-R$ 13,50');
      expect(formatBrl(-100000000), r'-R$ 1.000.000,00');
    });
  });
}

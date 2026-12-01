import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/money.dart';

void main() {
  group('Money', () {
    test('representa centavos e compara por valor', () {
      expect(const Money.fromCentavos(2850), const Money.fromCentavos(2850));
      expect(
        const Money.fromCentavos(2850).hashCode,
        const Money.fromCentavos(2850).hashCode,
      );
      expect(
        const Money.fromCentavos(2850),
        isNot(const Money.fromCentavos(2851)),
      );
      expect(Money.zero.centavos, 0);
    });

    test('fromReais converte para centavos', () {
      expect(Money.fromReais(28.5).centavos, 2850);
      expect(Money.fromReais(0).centavos, 0);
      expect(Money.fromReais(1234.56).centavos, 123456);
      expect(Money.fromReais(-13.5).centavos, -1350);
    });

    group('parse', () {
      test('aceita formato brasileiro', () {
        expect(Money.parse('28,50').centavos, 2850);
        expect(Money.parse('R\$ 1.234,56').centavos, 123456);
        expect(Money.parse(' 0,05 ').centavos, 5);
      });

      test('aceita ponto decimal', () {
        expect(Money.parse('1234.56').centavos, 123456);
        expect(Money.parse('0.05').centavos, 5);
      });

      test('aceita ponto como milhar', () {
        expect(Money.parse('1.234').centavos, 123400);
      });

      test('aceita valores negativos', () {
        expect(Money.parse('-13,50').centavos, -1350);
        expect(Money.parse('(13,50)').centavos, -1350);
      });

      test('arredonda a terceira casa', () {
        expect(Money.parse('1,994').centavos, 199);
        expect(Money.parse('1,995').centavos, 200);
      });

      test('rejeita texto vazio ou inválido', () {
        expect(() => Money.parse(''), throwsFormatException);
        expect(() => Money.parse('   '), throwsFormatException);
        expect(() => Money.parse('abc'), throwsFormatException);
        expect(() => Money.parse('R\$'), throwsFormatException);
      });
    });

    test('opera com soma, subtração e multiplicação inteira', () {
      const a = Money.fromCentavos(2850);
      const b = Money.fromCentavos(1350);

      expect((a + b).centavos, 4200);
      expect((a - b).centavos, 1500);
      expect((b - a).centavos, -1500);
      expect((a * 3).centavos, 8550);
      expect((a * 0).centavos, 0);
    });

    test('compara e sinaliza zero/negativo', () {
      const menor = Money.fromCentavos(100);
      const maior = Money.fromCentavos(200);

      expect(menor.compareTo(maior), lessThan(0));
      expect(maior.compareTo(menor), greaterThan(0));
      expect(menor.compareTo(const Money.fromCentavos(100)), 0);

      expect(Money.zero.isZero, isTrue);
      expect(menor.isZero, isFalse);
      expect(const Money.fromCentavos(-1).isNegative, isTrue);
      expect(menor.isNegative, isFalse);
    });

    test('formata com o formatador BRL', () {
      expect(const Money.fromCentavos(2850).formatBrl(), r'R$ 28,50');
      expect(const Money.fromCentavos(-1350).formatBrl(), r'-R$ 13,50');
      expect(Money.zero.formatBrl(), r'R$ 0,00');
    });
  });
}

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/core/formatters/input_formatter.dart';

void main() {
  group('formatarTelefone', () {
    test('formata celular de 11 dígitos', () {
      expect(formatarTelefone('11912345678'), '(11) 91234-5678');
    });

    test('formata fixo de 10 dígitos', () {
      expect(formatarTelefone('1134567890'), '(11) 3456-7890');
    });

    test('ignora máscara existente', () {
      expect(formatarTelefone('(11) 91234-5678'), '(11) 91234-5678');
    });

    test('devolve o texto aparado quando não reconhece', () {
      expect(formatarTelefone(' 123 '), '123');
      expect(formatarTelefone(''), '');
    });
  });

  group('formatarCep', () {
    test('formata 8 dígitos', () {
      expect(formatarCep('01001000'), '01001-000');
    });

    test('ignora máscara existente', () {
      expect(formatarCep('01001-000'), '01001-000');
    });

    test('devolve o texto aparado quando não reconhece', () {
      expect(formatarCep(' 0100 '), '0100');
      expect(formatarCep(''), '');
    });
  });
}

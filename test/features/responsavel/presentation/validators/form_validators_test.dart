import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/presentation/validators/form_validators.dart';

void main() {
  group('nomeValidator', () {
    test('aceita nomes de 2 a 120 caracteres, ignorando espaços', () {
      expect(nomeValidator()('Ana'), isNull);
      expect(nomeValidator()('  Maria Silva  '), isNull);
      expect(nomeValidator()('a' * 120), isNull);
    });

    test('rejeita vazio, curto ou longo', () {
      expect(nomeValidator()(null), isNotNull);
      expect(nomeValidator()(''), isNotNull);
      expect(nomeValidator()('   '), isNotNull);
      expect(nomeValidator()('A'), isNotNull);
      expect(nomeValidator()('a' * 121), isNotNull);
    });
  });

  group('telefoneValidator', () {
    test('aceita fixo e celular no formato mascarado', () {
      expect(telefoneValidator()('(11) 91234-5678'), isNull);
      expect(telefoneValidator()('(11) 3456-7890'), isNull);
      expect(telefoneValidator()(' (11) 91234-5678 '), isNull);
    });

    test('rejeita vazio, sem DDD ou fora da máscara', () {
      expect(telefoneValidator()(null), isNotNull);
      expect(telefoneValidator()(''), isNotNull);
      expect(telefoneValidator()('11912345678'), isNotNull);
      expect(telefoneValidator()('(1) 91234-5678'), isNotNull);
      expect(telefoneValidator()('(11) 9123-567'), isNotNull);
      expect(telefoneValidator()('abcdefghij'), isNotNull);
    });
  });

  group('telefoneOpcionalValidator', () {
    test('vazio passa', () {
      expect(telefoneOpcionalValidator()(null), isNull);
      expect(telefoneOpcionalValidator()(''), isNull);
      expect(telefoneOpcionalValidator()('   '), isNull);
    });

    test('valor informado precisa ser válido', () {
      expect(telefoneOpcionalValidator()('(11) 91234-5678'), isNull);
      expect(telefoneOpcionalValidator()('123'), isNotNull);
    });
  });

  group('cepOpcionalValidator', () {
    test('aceita vazio, com e sem máscara', () {
      expect(cepOpcionalValidator()(null), isNull);
      expect(cepOpcionalValidator()(''), isNull);
      expect(cepOpcionalValidator()('01001000'), isNull);
      expect(cepOpcionalValidator()('01001-000'), isNull);
      expect(cepOpcionalValidator()(' 01001-000 '), isNull);
    });

    test('rejeita tamanho errado', () {
      expect(cepOpcionalValidator()('0100100'), isNotNull);
      expect(cepOpcionalValidator()('010010000'), isNotNull);
      expect(cepOpcionalValidator()('abcdefgh'), isNotNull);
    });
  });

  group('ufOpcionalValidator', () {
    test('aceita vazio e sigla com 2 letras', () {
      expect(ufOpcionalValidator()(null), isNull);
      expect(ufOpcionalValidator()(''), isNull);
      expect(ufOpcionalValidator()('SP'), isNull);
      expect(ufOpcionalValidator()('sp'), isNull);
      expect(ufOpcionalValidator()(' RJ '), isNull);
    });

    test('rejeita outros formatos', () {
      expect(ufOpcionalValidator()('S'), isNotNull);
      expect(ufOpcionalValidator()('SPX'), isNotNull);
      expect(ufOpcionalValidator()('S1'), isNotNull);
    });
  });

  group('serieValidator', () {
    test('aceita série informada com até 60 caracteres', () {
      expect(serieValidator()('3º ano'), isNull);
      expect(serieValidator()('a' * 60), isNull);
    });

    test('rejeita vazio ou longo demais', () {
      expect(serieValidator()(null), isNotNull);
      expect(serieValidator()('  '), isNotNull);
      expect(serieValidator()('a' * 61), isNotNull);
    });
  });
}

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/validators/historico_validators.dart';

void main() {
  group('validarPeriodo', () {
    test('aceita período vazio, completo e início igual ao fim', () {
      expect(validarPeriodo(null, null), isNull);
      expect(
        validarPeriodo(DateTime(2026, 11, 1), DateTime(2026, 11, 30)),
        isNull,
      );
      expect(
        validarPeriodo(DateTime(2026, 11, 30), DateTime(2026, 11, 30)),
        isNull,
      );
    });

    test('aceita o mesmo dia com horários diferentes', () {
      expect(
        validarPeriodo(DateTime(2026, 11, 30, 18), DateTime(2026, 11, 30, 8)),
        isNull,
      );
    });

    test('rejeita período pela metade', () {
      expect(validarPeriodo(DateTime(2026, 11, 1), null), isNotNull);
      expect(validarPeriodo(null, DateTime(2026, 11, 30)), isNotNull);
    });

    test('rejeita início depois do fim', () {
      expect(
        validarPeriodo(DateTime(2026, 12, 1), DateTime(2026, 11, 30)),
        isNotNull,
      );
    });
  });
}

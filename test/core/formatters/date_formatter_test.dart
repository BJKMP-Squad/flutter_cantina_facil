import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_cantina_facil/core/formatters/date_formatter.dart';

void main() {
  setUpAll(initializeLocaleData);

  group('formatDate', () {
    test('formata no padrão brasileiro', () {
      expect(formatDate(DateTime(2026, 11, 30)), '30/11/2026');
      expect(formatDate(DateTime(2026, 1, 5)), '05/01/2026');
    });
  });

  group('formatDateTime', () {
    test('inclui hora e minuto com zeros à esquerda', () {
      expect(
        formatDateTime(DateTime(2026, 11, 30, 14, 5)),
        '30/11/2026 às 14:05',
      );
      expect(formatDateTime(DateTime(2026, 1, 5, 9, 0)), '05/01/2026 às 09:00');
    });
  });

  group('formatMesAno', () {
    test('formata mês por extenso em pt-BR', () {
      expect(formatMesAno(DateTime(2026, 3, 1)), 'março de 2026');
      expect(formatMesAno(DateTime(2026, 12, 31)), 'dezembro de 2026');
    });
  });

  group('formatIsoDate', () {
    test('usa yyyy-MM-dd com zeros à esquerda', () {
      expect(formatIsoDate(DateTime(2026, 1, 5)), '2026-01-05');
      expect(formatIsoDate(DateTime(2026, 11, 30, 23, 59)), '2026-11-30');
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_cantina_facil/core/error/failure.dart';

void main() {
  group('Failure', () {
    test('expõe um tipo por categoria de erro', () {
      expect(Failure.auth().kind, FailureKind.auth);
      expect(Failure.forbidden().kind, FailureKind.forbidden);
      expect(Failure.network().kind, FailureKind.network);
      expect(Failure.notFound().kind, FailureKind.notFound);
      expect(Failure.migrationMissing().kind, FailureKind.migrationMissing);
      expect(Failure.unknown().kind, FailureKind.unknown);
      expect(Failure.validation('x').kind, FailureKind.validation);
    });

    test('mensagens padrão são legíveis em pt-BR', () {
      expect(Failure.auth().message, contains('sessão'));
      expect(Failure.forbidden().message, isNotEmpty);
      expect(Failure.network().message, isNotEmpty);
      expect(Failure.notFound().message, isNotEmpty);
      expect(Failure.migrationMissing().message, isNotEmpty);
      expect(Failure.unknown().message, isNotEmpty);
    });

    test('validation preserva a mensagem recebida', () {
      const failure = Failure.validation('Informe o nome.');
      expect(failure.message, 'Informe o nome.');
    });

    test('é uma Exception (pode ser lançada)', () {
      expect(Failure.network(), isA<Exception>());
    });

    test('compara por tipo e mensagem', () {
      expect(Failure.auth(), equals(Failure.auth()));
      expect(Failure.auth().hashCode, Failure.auth().hashCode);
      expect(Failure.auth(), isNot(Failure.network()));
      expect(Failure.validation('a'), isNot(Failure.validation('b')));
    });

    test('toString mostra o tipo e a mensagem', () {
      expect(Failure.auth().toString(), contains('auth'));
      expect(Failure.auth().toString(), contains(Failure.auth().message));
    });
  });
}

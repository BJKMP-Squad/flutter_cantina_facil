import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/core/error/failure.dart';
import 'package:flutter_cantina_facil/core/ui/app_error_state.dart';

import '../../support/pump_app.dart';

void main() {
  testWidgets('mostra a mensagem do Failure e tenta de novo', (tester) async {
    var tentativas = 0;
    await pumpApp(
      tester,
      AppErrorState(
        failure: const Failure.network(),
        onRetry: () => tentativas++,
      ),
    );

    expect(find.text(const Failure.network().message), findsOneWidget);

    await tester.tap(find.text('Tentar novamente'));
    await tester.pump();

    expect(tentativas, 1);
  });

  testWidgets('mostra mensagem customizada de validação', (tester) async {
    await pumpApp(
      tester,
      AppErrorState(
        failure: const Failure.validation('Informe o nome.'),
        onRetry: () {},
      ),
    );

    expect(find.text('Informe o nome.'), findsOneWidget);
  });
}

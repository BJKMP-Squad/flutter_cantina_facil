import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/core/session/sessao.dart';

void main() {
  group('SessaoListenable', () {
    test('expõe o estado inicial e notifica ao sair', () async {
      var saiu = false;
      final sessao = SessaoListenable(
        autenticado: true,
        aoSair: () async => saiu = true,
      );
      var notificacoes = 0;
      sessao.addListener(() => notificacoes++);

      await sessao.sair();

      expect(saiu, isTrue);
      expect(sessao.autenticado, isFalse);
      expect(notificacoes, 1);
    });

    test('não notifica quando o estado não muda', () {
      final sessao = SessaoListenable(autenticado: true);
      var notificacoes = 0;
      sessao.addListener(() => notificacoes++);

      sessao.definirAutenticado(true);
      expect(notificacoes, 0);

      sessao.definirAutenticado(false);
      expect(notificacoes, 1);
    });

    test('sem ação de saída apenas atualiza o estado', () async {
      final sessao = SessaoListenable(autenticado: true);

      await sessao.sair();

      expect(sessao.autenticado, isFalse);
    });
  });
}

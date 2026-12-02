import 'package:flutter/material.dart';

class AppRoutes {
  AppRoutes._();

  static const String home = '/responsavel/home';
  static const String dados = '/responsavel/dados';
  static const String historico = '/responsavel/historico';

  /// Troca de aba da barra inferior: 0 = Home, 1 = Dados, 2 = Histórico.
  /// [atual] é a aba da tela que está chamando.
  static void navegarAba(
      BuildContext context,
      int indice, {
        required int atual,
      }) {
    if (indice == atual) return;
    final navigator = Navigator.of(context);

    if (indice == 0) {
      navigator.popUntil((r) => r.settings.name == home || r.isFirst);
      return;
    }

    final rota = indice == 1 ? dados : historico;
    if (atual == 0) {
      navigator.pushNamed(rota);
    } else {
      navigator.pushReplacementNamed(rota);
    }
  }
}
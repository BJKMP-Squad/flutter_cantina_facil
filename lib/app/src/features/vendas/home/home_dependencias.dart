import 'package:flutter/widgets.dart';

import 'package:flutter_cantina_facil/app/src/features/vendas/estoque/estoque_repository.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/historico_vendas/historico_vendas_repository.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/recarga/recarga_repository.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/unidade/unidade_repository.dart';

/// Tudo que a tela inicial precisa receber do restante do app.
/// Os repositórios devem ser implementados sobre os serviços já existentes.
class HomeDependencias {
  final HistoricoVendasRepository historico;
  final UnidadeRepository unidades;
  final RecargaRepository recarga;
  final EstoqueRepository estoque;

  /// Executa o logout JÁ EXISTENTE (encerrar sessão, limpar token etc.).
  final Future<void> Function() onLogout;

  /// Constrói a tela de login JÁ EXISTENTE.
  final WidgetBuilder loginBuilder;

  const HomeDependencias({
    required this.historico,
    required this.unidades,
    required this.recarga,
    required this.estoque,
    required this.onLogout,
    required this.loginBuilder,
  });
}

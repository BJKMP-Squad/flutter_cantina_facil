import 'package:flutter/material.dart';

import 'package:flutter_cantina_facil/app/src/core/ui/app_colors.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/home/home_dependencias.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/home/repositorios_pendentes.dart';
import 'package:flutter_cantina_facil/app/src/features/vendas/home/tela_inicial.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cantina Fácil',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.background,
      ),
      // O app abre direto na tela inicial.
      home: TelaInicial(
        // nomeUsuario: 'Nome', // opcional: aparece na saudação
        dependencias: HomeDependencias(
          // Troque cada "Pendente" pela implementação real (serviço do app).
          historico: const HistoricoVendasPendente(),
          unidades: const UnidadePendente(),
          recarga: const RecargaPendente(),
          estoque: const EstoquePendente(),

          // Logout já existente do app (limpar sessão/token), se houver.
          onLogout: () async {},

          // TROQUE pela sua tela de login real, ex.: (_) => const TelaLogin()
          // (import em features/auth/...). Provisório para o app compilar.
          loginBuilder: (_) => const _LoginProvisorio(),
        ),
      ),
    );
  }
}

/// Provisório: só existe para o botão "Sair" ter para onde ir.
/// Apague quando ligar o login real.
class _LoginProvisorio extends StatelessWidget {
  const _LoginProvisorio();

  @override
  Widget build(BuildContext context) => const Scaffold(
    body: Center(child: Text('Ligue aqui a sua tela de login')),
  );
}
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/session/sessao_provider.dart';
import '../../features/responsavel/presentation/pages/dados_cadastrais_page.dart';
import '../../features/responsavel/presentation/pages/historico_page.dart';
import '../../features/responsavel/presentation/pages/home_page.dart';
import '../../features/responsavel/presentation/pages/login_page.dart';
import 'app_shell.dart';
import 'sem_sessao_page.dart';

part 'app_router.g.dart';

/// Rotas do responsável.
///
/// A sessão já existente no Supabase é a única fonte de autenticação; login e
/// cadastro estão fora do escopo. Sem sessão, qualquer rota cai em
/// `/sem-sessao`; com sessão, essa rota volta para a Home.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final sessao = ref.watch(sessaoProvider);

  final router = GoRouter(
    initialLocation: '/login',
    refreshListenable: sessao,
    redirect: (context, state) {
      final local = state.matchedLocation;
      if (!sessao.autenticado) {
        return local == '/login' ? null : '/login';
      }
      if (local == '/login' || local == '/sem-sessao') return '/inicio';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(
        path: '/sem-sessao',
        builder: (context, state) => const SemSessaoPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/inicio',
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dados',
                builder: (context, state) => const DadosCadastraisPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/historico',
                builder: (context, state) => const HistoricoPage(),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text(
          'Página não encontrada.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
    ),
  );

  ref.onDispose(router.dispose);
  return router;
}

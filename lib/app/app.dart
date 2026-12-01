import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app/router/app_router.dart';
import 'theme/app_theme.dart';

/// Raiz do app: tema claro único, locale pt-BR e rotas do responsável.
class CantinaFacilApp extends ConsumerWidget {
  const CantinaFacilApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Cantina Fácil',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      locale: const Locale('pt', 'BR'),
      supportedLocales: const [Locale('pt', 'BR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routerConfig: router,
    );
  }
}

/// Fallback quando as credenciais não foram passadas por `--dart-define`.
///
/// Evita inicializar o Supabase com valores vazios e deixa a correção explícita
/// para quem estiver rodando o app.
class ConfiguracaoAusenteApp extends StatelessWidget {
  const ConfiguracaoAusenteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cantina Fácil',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Configure SUPABASE_URL e SUPABASE_ANON_KEY com --dart-define '
                'para iniciar o app.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import 'package:flutter_cantina_facil/app/src/core/constants/app_routes.dart';
import 'package:flutter_cantina_facil/app/src/core/theme/theme.dart';
import 'package:flutter_cantina_facil/app/src/core/theme/util.dart';
import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/data/datasources/responsavel_local_datasource.dart';
import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/data/repositories/responsavel_repository_impl.dart';
import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/presentation/pages/dados_cadastrais_page.dart';
import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/presentation/pages/historico_compras_page.dart';
import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/presentation/pages/responsavel_home_page.dart';
import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/presentation/providers/responsavel_controller.dart';

void main() {
  runApp(const CantinaFacilApp());
}

class CantinaFacilApp extends StatefulWidget {
  const CantinaFacilApp({super.key});

  @override
  State<CantinaFacilApp> createState() => _CantinaFacilAppState();
}

class _CantinaFacilAppState extends State<CantinaFacilApp> {
  /// Estado compartilhado das telas secundárias do responsável.
  late final ResponsavelController _responsavelController =
  ResponsavelController(
    ResponsavelRepositoryImpl(ResponsavelLocalDatasource()),
  )..carregar();

  @override
  void dispose() {
    _responsavelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = createTextTheme(
      context,
      'Plus Jakarta Sans',
      'Plus Jakarta Sans',
    );
    final materialTheme = MaterialTheme(textTheme);

    return MaterialApp(
      title: 'Cantina Fácil',
      debugShowCheckedModeBanner: false,
      theme: materialTheme.light(),
      darkTheme: materialTheme.dark(),
      initialRoute: AppRoutes.home, 
      routes: {
        AppRoutes.home: (_) => const ResponsavelHomePage(),
        AppRoutes.dados: (_) =>
            DadosCadastraisPage(controller: _responsavelController),
        AppRoutes.historico: (_) =>
            HistoricoComprasPage(controller: _responsavelController),
      },
    );
  }
}
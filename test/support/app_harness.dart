import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_cantina_facil/app/app.dart';
import 'package:flutter_cantina_facil/core/session/sessao.dart';
import 'package:flutter_cantina_facil/core/session/sessao_provider.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/providers/responsavel_repository_provider.dart';

import 'fake_responsavel_repository.dart';

/// App completo com Supabase substituído por sessão e repositório fakes.
Widget cantinaTestApp(
  FakeResponsavelRepository repositorio, {
  bool autenticado = true,
}) {
  return ProviderScope(
    overrides: [
      sessaoProvider.overrideWithValue(
        SessaoListenable(autenticado: autenticado),
      ),
      responsavelRepositoryProvider.overrideWithValue(repositorio),
    ],
    child: const CantinaFacilApp(),
  );
}

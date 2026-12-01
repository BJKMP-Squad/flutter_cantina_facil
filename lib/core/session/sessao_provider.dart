import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../supabase/supabase_providers.dart';
import 'sessao.dart';

part 'sessao_provider.g.dart';

/// Liga a sessão do Supabase ao `SessaoListenable` observado pelo roteador.
@Riverpod(keepAlive: true)
SessaoListenable sessao(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  final sessao = SessaoListenable(
    autenticado: client.auth.currentUser != null,
    aoSair: client.auth.signOut,
  );

  final assinatura = client.auth.onAuthStateChange.listen((estado) {
    sessao.definirAutenticado(estado.session != null);
  });

  ref.onDispose(() {
    unawaited(assinatura.cancel());
    sessao.dispose();
  });

  return sessao;
}

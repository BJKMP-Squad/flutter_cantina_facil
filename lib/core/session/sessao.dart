import 'package:flutter/foundation.dart';

/// Sessão do responsável, observável pelo `go_router`.
///
/// Login/cadastro estão fora do escopo: o app apenas consome a sessão já
/// persistida pelo `supabase_flutter`. A classe é independente de Supabase para
/// poder ser testada com um fake.
class SessaoListenable extends ValueNotifier<bool> {
  SessaoListenable({required bool autenticado, this.aoSair})
    : super(autenticado);

  /// Ação opcional executada ao sair (ex.: `auth.signOut` do Supabase).
  final Future<void> Function()? aoSair;

  bool get autenticado => value;

  Future<void> sair() async {
    await aoSair?.call();
    definirAutenticado(false);
  }

  /// Atualiza o estado sem duplicar notificações (`ValueNotifier` compara).
  void definirAutenticado(bool valor) => value = valor;
}

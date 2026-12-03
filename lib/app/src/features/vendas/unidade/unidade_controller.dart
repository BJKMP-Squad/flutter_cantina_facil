import 'package:flutter/foundation.dart';

import 'unidade.dart';

/// Guarda a unidade selecionada enquanto o app está aberto e avisa a
/// interface quando ela muda (o cabeçalho da tela inicial se atualiza).
///
/// Para PERSISTIR entre aberturas do app, grave o id em [selecionar]
/// (ex.: SharedPreferences ou o mecanismo de sessão que o app já usa)
/// e restaure-o ao iniciar.
class UnidadeController extends ChangeNotifier {
  UnidadeController._();
  static final UnidadeController instance = UnidadeController._();

  Unidade? _selecionada;
  Unidade? get selecionada => _selecionada;

  void selecionar(Unidade unidade) {
    _selecionada = unidade;
    notifyListeners();
  }

  void limpar() {
    _selecionada = null;
    notifyListeners();
  }
}

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/dependente.dart';
import 'responsavel_repository_provider.dart';
import 'retry_policy.dart';

part 'dependentes_provider.g.dart';

/// Filhos vinculados ao responsável autenticado.
@Riverpod(keepAlive: true, retry: retryOnNetwork)
Future<List<Dependente>> dependentes(Ref ref) =>
    ref.watch(responsavelRepositoryProvider).listarDependentes();

/// Filho selecionado nas telas do responsável.
///
/// Preserva a escolha enquanto a lista é recarregada e cai para o primeiro
/// filho quando a seleção some (lista vazia ou vínculo removido).
@Riverpod(keepAlive: true)
class FilhoSelecionado extends _$FilhoSelecionado {
  String? _selecionado;

  @override
  String? build() {
    final lista = ref.watch(dependentesProvider).value ?? const <Dependente>[];
    if (lista.isEmpty) return _selecionado = null;

    final atual = _selecionado;
    if (atual != null && lista.any((dependente) => dependente.id == atual)) {
      return atual;
    }
    return _selecionado = lista.first.id;
  }

  void selecionar(String id) {
    final lista = ref.read(dependentesProvider).value;
    if (lista == null || !lista.any((dependente) => dependente.id == id)) {
      return;
    }
    _selecionado = id;
    state = id;
  }
}

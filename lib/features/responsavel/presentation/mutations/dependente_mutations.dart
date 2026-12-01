import 'package:flutter_riverpod/experimental/mutation.dart';

import '../../domain/entities/dependente.dart';
import '../providers/dados_cadastrais_provider.dart';
import '../providers/dependentes_provider.dart';
import '../providers/responsavel_repository_provider.dart';

/// Edição de nome/ano-turma de um dependente.
final salvarDependenteMutation = Mutation<Dependente>(
  label: 'salvarDependente',
);

/// Executa a mutation e invalida lista e dados cadastrais no sucesso.
Future<Dependente?> salvarDependente(
  MutationTarget target, {
  required String alunoId,
  required String nome,
  required String serie,
}) async {
  final container = target.container;
  try {
    final atualizado = await salvarDependenteMutation.run(target, (tsx) async {
      final repositorio = tsx.get(responsavelRepositoryProvider);
      return repositorio.atualizarDependente(
        alunoId: alunoId,
        nome: nome,
        serie: serie,
      );
    });
    container.invalidate(dependentesProvider);
    container.invalidate(dadosCadastraisProvider);
    return atualizado;
  } catch (_) {
    return null;
  }
}

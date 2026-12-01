import 'package:flutter_riverpod/experimental/mutation.dart';

import '../../domain/entities/atualizar_perfil_input.dart';
import '../../domain/entities/responsavel.dart';
import '../providers/dados_cadastrais_provider.dart';
import '../providers/responsavel_repository_provider.dart';

/// Envio do formulário de dados cadastrais.
final salvarPerfilMutation = Mutation<Responsavel>(label: 'salvarPerfil');

/// Executa a mutation e invalida os dados derivados no sucesso.
///
/// O erro fica em `MutationError` (observado pela página); aqui devolvemos
/// `null` para o chamador não precisar tratar exceção.
Future<Responsavel?> salvarPerfil(
  MutationTarget target,
  AtualizarPerfilInput input,
) async {
  final container = target.container;
  try {
    final atualizado = await salvarPerfilMutation.run(target, (tsx) async {
      final repositorio = tsx.get(responsavelRepositoryProvider);
      return repositorio.atualizarPerfil(input);
    });
    container.invalidate(dadosCadastraisProvider);
    return atualizado;
  } catch (_) {
    return null;
  }
}

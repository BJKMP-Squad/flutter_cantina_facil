import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/dependente.dart';
import '../../domain/entities/responsavel.dart';
import '../view_models/dados_cadastrais.dart';
import 'dependentes_provider.dart';
import 'responsavel_repository_provider.dart';
import 'retry_policy.dart';

part 'dados_cadastrais_provider.g.dart';

/// Perfil + dependentes da tela de dados cadastrais.
@Riverpod(keepAlive: true, retry: retryOnNetwork)
Future<DadosCadastrais> dadosCadastrais(Ref ref) async {
  final repositorio = ref.watch(responsavelRepositoryProvider);
  final perfil = repositorio.obterPerfil();
  final dependentes = ref.watch(dependentesProvider.future);

  // `Future.wait` registra listener nos dois futures de imediato. Await um por
  // um deixaria o primeiro erro sem observador até o outro terminar, e o Dart
  // reportaria isso como erro assíncrono não tratado.
  final resultados = await Future.wait<Object?>([perfil, dependentes]);

  return DadosCadastrais(
    responsavel: resultados[0] as Responsavel,
    dependentes: resultados[1] as List<Dependente>,
  );
}

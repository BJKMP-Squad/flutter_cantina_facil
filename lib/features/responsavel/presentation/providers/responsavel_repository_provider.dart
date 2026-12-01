import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/supabase/supabase_providers.dart';
import '../../data/datasources/supabase_responsavel_data_source.dart';
import '../../data/repositories/supabase_responsavel_repository.dart';
import '../../domain/repositories/responsavel_repository.dart';

part 'responsavel_repository_provider.g.dart';

/// Repositório real, montado sobre o cliente Supabase da sessão.
///
/// Testes substituem este provider por um fake; nenhum widget importa a
/// implementação de dados diretamente.
@Riverpod(keepAlive: true)
ResponsavelRepository responsavelRepository(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return SupabaseResponsavelRepository(SupabaseResponsavelDataSource(client));
}

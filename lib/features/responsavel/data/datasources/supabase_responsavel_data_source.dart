import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/formatters/date_formatter.dart';
import '../../domain/entities/atualizar_perfil_input.dart';
import 'responsavel_data_source.dart';

/// Implementação sobre as RPCs `SECURITY DEFINER` escopadas por `auth.uid()`.
///
/// Nenhuma tabela é consultada diretamente: o responsável só enxerga o que as
/// funções devolvem para o vínculo dele.
class SupabaseResponsavelDataSource implements ResponsavelDataSource {
  SupabaseResponsavelDataSource(this._client);

  final SupabaseClient _client;

  @override
  Future<List<Map<String, dynamic>>> obterPerfil() async =>
      _lista(await _client.rpc('fn_obter_meu_perfil'));

  @override
  Future<List<Map<String, dynamic>>> listarDependentes() async =>
      _lista(await _client.rpc('fn_listar_meus_dependentes'));

  @override
  Future<List<Map<String, dynamic>>> consultarDependente(
    String alunoId,
  ) async => _lista(
    await _client.rpc(
      'fn_consultar_dados_dependente',
      params: {'p_id_aluno': alunoId},
    ),
  );

  @override
  Future<List<Map<String, dynamic>>> listarProdutos() async =>
      _lista(await _client.rpc('fn_listar_produtos_dos_dependentes'));

  @override
  Future<Map<String, dynamic>> listarHistorico({
    required String alunoId,
    DateTime? dataInicio,
    DateTime? dataFim,
    String? produtoId,
    int? limite,
  }) async {
    final data = await _client.rpc(
      'fn_historico_gastos_aluno',
      params: {
        'p_id_aluno': alunoId,
        'p_data_inicio': dataInicio == null ? null : formatIsoDate(dataInicio),
        'p_data_fim': dataFim == null ? null : formatIsoDate(dataFim),
        'p_id_produto': produtoId,
        'p_limite': limite,
      },
    );
    return data is Map ? data.cast<String, dynamic>() : const {};
  }

  @override
  Future<List<Map<String, dynamic>>> atualizarPerfil(
    AtualizarPerfilInput input,
  ) async {
    final endereco = input.endereco;
    return _lista(
      await _client.rpc(
        'fn_atualizar_meu_perfil',
        params: {
          'p_nome': input.nome,
          'p_celular': input.celular,
          'p_nome_contato_alternativo': input.contatoAlternativoNome,
          'p_celular_contato_alternativo': input.contatoAlternativoCelular,
          'p_endereco': endereco?.logradouro,
          'p_num_end': endereco?.numero,
          'p_bairro': endereco?.bairro,
          'p_cep': endereco?.cep,
          'p_cidade': endereco?.cidade,
          'p_estado': endereco?.estado,
          'p_complemento': endereco?.complemento,
        },
      ),
    );
  }

  @override
  Future<List<Map<String, dynamic>>> atualizarDependente({
    required String alunoId,
    required String nome,
    required String serie,
  }) async {
    return _lista(
      await _client.rpc(
        'fn_atualizar_dependente',
        params: {
          'p_id_aluno': alunoId,
          'p_nome_completo': nome,
          'p_serie': serie,
        },
      ),
    );
  }

  static List<Map<String, dynamic>> _lista(Object? data) {
    if (data is! List) return const [];
    return data
        .whereType<Map>()
        .map((item) => item.cast<String, dynamic>())
        .toList();
  }
}

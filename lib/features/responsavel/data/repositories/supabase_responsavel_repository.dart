import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/atualizar_perfil_input.dart';
import '../../domain/entities/compra.dart';
import '../../domain/entities/dependente.dart';
import '../../domain/entities/produto_opcao.dart';
import '../../domain/entities/responsavel.dart';
import '../../domain/repositories/responsavel_repository.dart';
import '../datasources/responsavel_data_source.dart';
import '../dto/dependente_dto.dart';
import '../dto/historico_dto.dart';
import '../dto/produto_opcao_dto.dart';
import '../dto/responsavel_dto.dart';
import '../mappers/dto_mappers.dart';

/// Repositório do responsável: converte payloads em entidades e erros de
/// infraestrutura em [Failure].
class SupabaseResponsavelRepository implements ResponsavelRepository {
  SupabaseResponsavelRepository(this._dataSource);

  final ResponsavelDataSource _dataSource;

  @override
  Future<Responsavel> obterPerfil() => _executar(() async {
    final linhas = await _dataSource.obterPerfil();
    if (linhas.isEmpty) throw const Failure.notFound();
    return responsavelFromDto(ResponsavelDto.fromMap(linhas.first));
  });

  @override
  Future<List<Dependente>> listarDependentes() => _executar(() async {
    final linhas = await _dataSource.listarDependentes();
    return linhas.map(DependenteDto.fromMap).map(dependenteFromDto).toList();
  });

  @override
  Future<Dependente> consultarDependente(String alunoId) => _executar(() async {
    final linhas = await _dataSource.consultarDependente(alunoId);
    if (linhas.isEmpty) throw const Failure.notFound();
    return dependenteFromDto(DependenteDto.fromMap(linhas.first));
  });

  @override
  Future<List<ProdutoOpcao>> listarProdutosDosDependentes() =>
      _executar(() async {
        final linhas = await _dataSource.listarProdutos();
        return linhas
            .map(ProdutoOpcaoDto.fromMap)
            .map(produtoOpcaoFromDto)
            .toList();
      });

  @override
  Future<List<Compra>> listarHistorico({
    required String alunoId,
    DateTime? dataInicio,
    DateTime? dataFim,
    String? produtoId,
    int? limite,
  }) => _executar(() async {
    final payload = await _dataSource.listarHistorico(
      alunoId: alunoId,
      dataInicio: dataInicio,
      dataFim: dataFim,
      produtoId: produtoId,
      limite: limite,
    );
    final compras = historicoFromDto(HistoricoDto.fromMap(payload));
    compras.sort((a, b) => b.dataHora.compareTo(a.dataHora));
    return compras;
  });

  @override
  Future<Responsavel> atualizarPerfil(AtualizarPerfilInput input) =>
      _executar(() async {
        final linhas = await _dataSource.atualizarPerfil(input);
        if (linhas.isEmpty) throw const Failure.notFound();
        return responsavelFromDto(ResponsavelDto.fromMap(linhas.first));
      });

  @override
  Future<Dependente> atualizarDependente({
    required String alunoId,
    required String nome,
    required String serie,
  }) => _executar(() async {
    final linhas = await _dataSource.atualizarDependente(
      alunoId: alunoId,
      nome: nome,
      serie: serie,
    );
    if (linhas.isEmpty) throw const Failure.notFound();
    return dependenteFromDto(DependenteDto.fromMap(linhas.first));
  });

  Future<T> _executar<T>(Future<T> Function() acao) async {
    try {
      return await acao();
    } on Failure {
      rethrow;
    } on PostgrestException catch (erro) {
      throw _mapearPostgrest(erro);
    } on TimeoutException {
      throw const Failure.network();
    } catch (erro) {
      throw _mapearDesconhecido(erro);
    }
  }

  Failure _mapearPostgrest(PostgrestException erro) {
    if (erro.code == 'PGRST202') return const Failure.migrationMissing();

    final mensagem = erro.message.toLowerCase();
    if (mensagem.contains('not_authenticated')) return const Failure.auth();
    if (mensagem.contains('not_authorized')) return const Failure.forbidden();
    if (mensagem.contains('not_found')) return const Failure.notFound();
    if (mensagem.contains('invalid_')) {
      return Failure.validation(
        _mensagensDeValidacao[mensagem] ??
            'Dados inválidos. Confira os campos e tente novamente.',
      );
    }
    return const Failure.unknown();
  }

  Failure _mapearDesconhecido(Object erro) {
    final texto = erro.toString().toLowerCase();
    const sinaisDeRede = [
      'socketexception',
      'clientexception',
      'timeoutexception',
      'failed host lookup',
      'connection refused',
      'connection closed',
      'network is unreachable',
      'xmlhttprequest',
    ];
    if (sinaisDeRede.any(texto.contains)) return const Failure.network();
    return const Failure.unknown();
  }
}

const Map<String, String> _mensagensDeValidacao = {
  'invalid_nome': 'Informe um nome válido (2 a 120 caracteres).',
  'invalid_celular': 'Informe um telefone válido com DDD.',
  'invalid_celular_contato_alternativo':
      'Informe um telefone alternativo válido com DDD.',
  'invalid_cep': 'Informe um CEP válido com 8 dígitos.',
  'invalid_estado': 'Informe a UF com 2 letras.',
  'invalid_serie': 'Informe uma série válida (até 60 caracteres).',
  'invalid_periodo': 'A data inicial não pode ser depois da final.',
  'invalid_limite': 'Limite de resultados inválido.',
};

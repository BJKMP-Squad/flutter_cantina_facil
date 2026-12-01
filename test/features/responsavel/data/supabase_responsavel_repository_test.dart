import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:flutter_cantina_facil/core/error/failure.dart';
import 'package:flutter_cantina_facil/features/responsavel/data/datasources/responsavel_data_source.dart';
import 'package:flutter_cantina_facil/features/responsavel/data/repositories/supabase_responsavel_repository.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/atualizar_perfil_input.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/endereco.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/money.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/status_dependente.dart';

import 'fixtures/fixtures.dart';

class _FakeDataSource implements ResponsavelDataSource {
  List<Map<String, dynamic>> perfil = lerListaFixture('perfil.json');
  List<Map<String, dynamic>> dependentes = lerListaFixture('dependentes.json');
  List<Map<String, dynamic>> produtos = lerListaFixture('produtos.json');
  Map<String, dynamic> historico = lerMapaFixture('historico.json');

  Object? erro;

  String? consultaAlunoId;
  String? historicoAlunoId;
  DateTime? historicoInicio;
  DateTime? historicoFim;
  String? historicoProdutoId;
  int? historicoLimite;
  String? atualizarAlunoId;
  String? atualizarNome;
  String? atualizarSerie;
  AtualizarPerfilInput? inputPerfil;

  Future<T> _responder<T>(T valor) async {
    final falha = erro;
    if (falha != null) throw falha;
    return valor;
  }

  @override
  Future<List<Map<String, dynamic>>> obterPerfil() => _responder(perfil);

  @override
  Future<List<Map<String, dynamic>>> listarDependentes() =>
      _responder(dependentes);

  @override
  Future<List<Map<String, dynamic>>> consultarDependente(String alunoId) {
    consultaAlunoId = alunoId;
    return _responder(
      dependentes.where((d) => d['id_aluno'] == alunoId).toList(),
    );
  }

  @override
  Future<List<Map<String, dynamic>>> listarProdutos() => _responder(produtos);

  @override
  Future<Map<String, dynamic>> listarHistorico({
    required String alunoId,
    DateTime? dataInicio,
    DateTime? dataFim,
    String? produtoId,
    int? limite,
  }) {
    historicoAlunoId = alunoId;
    historicoInicio = dataInicio;
    historicoFim = dataFim;
    historicoProdutoId = produtoId;
    historicoLimite = limite;
    return _responder(historico);
  }

  @override
  Future<List<Map<String, dynamic>>> atualizarPerfil(
    AtualizarPerfilInput input,
  ) {
    inputPerfil = input;
    return _responder(perfil);
  }

  @override
  Future<List<Map<String, dynamic>>> atualizarDependente({
    required String alunoId,
    required String nome,
    required String serie,
  }) {
    atualizarAlunoId = alunoId;
    atualizarNome = nome;
    atualizarSerie = serie;
    return _responder(
      dependentes.where((d) => d['id_aluno'] == alunoId).toList(),
    );
  }
}

void main() {
  late _FakeDataSource dataSource;
  late SupabaseResponsavelRepository repository;

  setUp(() {
    dataSource = _FakeDataSource();
    repository = SupabaseResponsavelRepository(dataSource);
  });

  group('leituras', () {
    test('obterPerfil mapeia o primeiro registro', () async {
      final perfil = await repository.obterPerfil();

      expect(perfil.nome, 'Maria Silva');
      expect(perfil.celular, '11912345678');
      expect(perfil.endereco?.bairro, 'Centro');
    });

    test('obterPerfil vazio lança Failure.notFound', () async {
      dataSource.perfil = [];

      await expectLater(
        repository.obterPerfil(),
        throwsA(
          isA<Failure>().having((f) => f.kind, 'kind', FailureKind.notFound),
        ),
      );
    });

    test('listarDependentes preserva a ordem e mapeia status/saldo', () async {
      final dependentes = await repository.listarDependentes();

      expect(dependentes, hasLength(2));
      expect(dependentes.first.nome, 'Lucas Silva');
      expect(dependentes.first.saldo, const Money.fromCentavos(2850));
      expect(dependentes.first.status, StatusDependente.ativo);
      expect(dependentes.last.status, StatusDependente.inativo);
    });

    test('consultarDependente consulta o aluno certo', () async {
      final dependente = await repository.consultarDependente(
        'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb',
      );

      expect(
        dataSource.consultaAlunoId,
        'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb',
      );
      expect(dependente.nome, 'Sofia Silva');
    });

    test('consultarDependente inexistente lança Failure.notFound', () async {
      await expectLater(
        repository.consultarDependente('nao-existe'),
        throwsA(
          isA<Failure>().having((f) => f.kind, 'kind', FailureKind.notFound),
        ),
      );
    });

    test('listarProdutosDosDependentes mapeia as opções', () async {
      final produtos = await repository.listarProdutosDosDependentes();

      expect(produtos, hasLength(2));
      expect(produtos.first.nome, 'Cupcake de Chocolate');
      expect(produtos.first.emoji, '🧁');
    });
  });

  group('listarHistorico', () {
    test(
      'repassa os filtros e ordena da compra mais recente para a mais antiga',
      () async {
        dataSource.historico = {
          ...dataSource.historico,
          'compras': (dataSource.historico['compras'] as List).reversed
              .toList(),
        };

        final compras = await repository.listarHistorico(
          alunoId: 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
          dataInicio: DateTime(2026, 11, 1),
          dataFim: DateTime(2026, 11, 30),
          produtoId: 'cccccccc-cccc-cccc-cccc-cccccccccccc',
          limite: 10,
        );

        expect(
          dataSource.historicoAlunoId,
          'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
        );
        expect(dataSource.historicoInicio, DateTime(2026, 11, 1));
        expect(dataSource.historicoFim, DateTime(2026, 11, 30));
        expect(
          dataSource.historicoProdutoId,
          'cccccccc-cccc-cccc-cccc-cccccccccccc',
        );
        expect(dataSource.historicoLimite, 10);

        expect(compras.first.id, 'eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee');
        expect(compras.last.id, 'ffffffff-ffff-ffff-ffff-ffffffffffff');
      },
    );

    test('histórico vazio é sucesso', () async {
      dataSource.historico = lerMapaFixture('historico_vazio.json');

      final compras = await repository.listarHistorico(alunoId: 'a1');

      expect(compras, isEmpty);
    });
  });

  group('escritas', () {
    test('atualizarPerfil repassa os campos editáveis', () async {
      final perfil = await repository.atualizarPerfil(
        AtualizarPerfilInput(
          nome: 'Maria Souza',
          celular: '(11) 91234-5678',
          contatoAlternativoNome: 'José',
          contatoAlternativoCelular: '11987654321',
          endereco: const Endereco(logradouro: 'Rua Nova', cep: '01001000'),
        ),
      );

      final input = dataSource.inputPerfil!;
      expect(input.nome, 'Maria Souza');
      expect(input.celular, '(11) 91234-5678');
      expect(input.contatoAlternativoNome, 'José');
      expect(input.endereco?.logradouro, 'Rua Nova');
      expect(perfil.nome, 'Maria Silva');
    });

    test('atualizarPerfil sem endereço envia nulos', () async {
      await repository.atualizarPerfil(
        const AtualizarPerfilInput(nome: 'Maria', celular: '11912345678'),
      );

      final input = dataSource.inputPerfil!;
      expect(input.endereco, isNull);
      expect(input.contatoAlternativoNome, isNull);
    });

    test('atualizarDependente repassa aluno, nome e série', () async {
      final dependente = await repository.atualizarDependente(
        alunoId: 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
        nome: 'Lucas Souza',
        serie: '4º ano',
      );

      expect(
        dataSource.atualizarAlunoId,
        'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
      );
      expect(dataSource.atualizarNome, 'Lucas Souza');
      expect(dataSource.atualizarSerie, '4º ano');
      expect(dependente.nome, 'Lucas Silva');
    });
  });

  group('mapeamento de erros', () {
    Future<Failure> capturar(Future<Object?> Function() acao) async {
      try {
        await acao();
      } on Failure catch (failure) {
        return failure;
      }
      fail('esperava Failure');
    }

    test('não autenticado vira Failure.auth', () async {
      dataSource.erro = const PostgrestException(
        message: 'not_authenticated',
        code: 'P0001',
      );

      final failure = await capturar(repository.obterPerfil);
      expect(failure.kind, FailureKind.auth);
    });

    test('sem vínculo vira Failure.forbidden', () async {
      dataSource.erro = const PostgrestException(
        message: 'not_authorized',
        code: 'P0001',
      );

      final failure = await capturar(() => repository.listarDependentes());
      expect(failure.kind, FailureKind.forbidden);
    });

    test(
      'validação de campo vira Failure.validation com mensagem amigável',
      () async {
        dataSource.erro = const PostgrestException(
          message: 'invalid_celular_contato_alternativo',
          code: 'P0001',
        );

        final failure = await capturar(
          () => repository.atualizarPerfil(
            const AtualizarPerfilInput(nome: 'Maria', celular: '11912345678'),
          ),
        );

        expect(failure.kind, FailureKind.validation);
        expect(failure.message.toLowerCase(), contains('telefone'));
      },
    );

    test('registro inexistente vira Failure.notFound', () async {
      dataSource.erro = const PostgrestException(
        message: 'profile_not_found',
        code: 'P0001',
      );

      final failure = await capturar(repository.obterPerfil);
      expect(failure.kind, FailureKind.notFound);
    });

    test('RPC ausente vira Failure.migrationMissing', () async {
      dataSource.erro = const PostgrestException(
        message: 'Could not find the function',
        code: 'PGRST202',
      );

      final failure = await capturar(repository.obterPerfil);
      expect(failure.kind, FailureKind.migrationMissing);
    });

    test('falha de rede vira Failure.network', () async {
      dataSource.erro = Exception('SocketException: Failed host lookup');

      final failure = await capturar(repository.obterPerfil);
      expect(failure.kind, FailureKind.network);
    });

    test('timeout vira Failure.network', () async {
      dataSource.erro = TimeoutException('demorou');

      final failure = await capturar(repository.obterPerfil);
      expect(failure.kind, FailureKind.network);
    });

    test('erro desconhecido vira Failure.unknown', () async {
      dataSource.erro = Exception('boom');

      final failure = await capturar(repository.obterPerfil);
      expect(failure.kind, FailureKind.unknown);
    });

    test('Failure já tipado é preservado', () async {
      dataSource.erro = const Failure.forbidden();

      final failure = await capturar(repository.obterPerfil);
      expect(failure.kind, FailureKind.forbidden);
    });
  });
}

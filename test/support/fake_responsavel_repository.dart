import 'package:flutter_cantina_facil/features/responsavel/domain/entities/atualizar_perfil_input.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/compra.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/dependente.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/endereco.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/item_compra.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/produto_opcao.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/responsavel.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/repositories/responsavel_repository.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/money.dart';

Responsavel responsavelFake({
  String id = 'u1',
  String nome = 'Maria Silva',
  String? celular = '11912345678',
  DateTime? clienteDesde,
}) => Responsavel(
  id: id,
  nome: nome,
  email: 'maria@example.com',
  cpf: '12345678901',
  celular: celular,
  contatoAlternativoNome: 'José',
  contatoAlternativoCelular: '11987654321',
  clienteDesde: clienteDesde ?? DateTime(2024, 3, 10),
  endereco: const Endereco(
    logradouro: 'Rua das Flores',
    numero: '120',
    bairro: 'Centro',
    cep: '01001000',
    cidade: 'São Paulo',
    estado: 'SP',
  ),
);

Dependente dependenteFake({
  String id = 'a1',
  String nome = 'Ana',
  String instituicao = 'Colégio Aurora',
  String anoTurma = '3º ano',
  bool ativo = true,
  int saldoCentavos = 5000,
  int metaCentavos = 10000,
  int limiteCentavos = 1000,
}) => Dependente(
  id: id,
  nome: nome,
  instituicao: instituicao,
  anoTurma: anoTurma,
  ativo: ativo,
  saldo: Money.fromCentavos(saldoCentavos),
  meta: Money.fromCentavos(metaCentavos),
  limiteSaldoBaixo: Money.fromCentavos(limiteCentavos),
);

Compra compraFake({
  String id = 'v1',
  DateTime? dataHora,
  String alunoId = 'a1',
  String alunoNome = 'Ana',
  String instituicao = 'Colégio Aurora',
  int totalCentavos = 850,
}) => Compra(
  id: id,
  dataHora: dataHora ?? DateTime(2026, 11, 28, 12, 30),
  alunoId: alunoId,
  alunoNome: alunoNome,
  instituicao: instituicao,
  total: Money.fromCentavos(totalCentavos),
  itens: [
    ItemCompra(
      produtoNome: 'Pão de queijo',
      emoji: '🥐',
      quantidade: 1,
      precoUnitario: Money.fromCentavos(totalCentavos),
      total: Money.fromCentavos(totalCentavos),
    ),
  ],
);

/// Registro de uma chamada ao histórico, para verificar filtros repassados.
class ChamadaHistorico {
  const ChamadaHistorico({
    required this.alunoId,
    this.dataInicio,
    this.dataFim,
    this.produtoId,
    this.limite,
  });

  final String alunoId;
  final DateTime? dataInicio;
  final DateTime? dataFim;
  final String? produtoId;
  final int? limite;
}

/// Repositório em memória para testes de providers e mutations.
class FakeResponsavelRepository implements ResponsavelRepository {
  FakeResponsavelRepository({
    Responsavel? perfil,
    List<Dependente>? dependentes,
    List<ProdutoOpcao>? produtos,
    Map<String, List<Compra>>? historico,
  }) : perfil = perfil ?? responsavelFake(),
       dependentes =
           dependentes ??
           [
             dependenteFake(),
             dependenteFake(id: 'a2', nome: 'Beto', saldoCentavos: 200),
           ],
       produtos =
           produtos ??
           const [
             ProdutoOpcao(id: 'p1', nome: 'Pão de queijo', emoji: '🥐'),
             ProdutoOpcao(id: 'p2', nome: 'Suco', emoji: '🧃'),
           ],
       historico = historico ?? {};

  Responsavel perfil;
  List<Dependente> dependentes;
  List<ProdutoOpcao> produtos;
  Map<String, List<Compra>> historico;

  Object? erroPerfil;
  Object? erroDependentes;
  Object? erroProdutos;
  Object? erroHistorico;
  Object? erroAtualizarPerfil;
  Object? erroAtualizarDependente;

  int chamadasPerfil = 0;
  int chamadasDependentes = 0;
  int chamadasProdutos = 0;
  final List<ChamadaHistorico> chamadasHistorico = [];
  final List<AtualizarPerfilInput> perfisSalvos = [];
  final List<({String alunoId, String nome, String serie})> dependentesSalvos =
      [];

  @override
  Future<Responsavel> obterPerfil() async {
    chamadasPerfil++;
    _lancar(erroPerfil);
    return perfil;
  }

  @override
  Future<List<Dependente>> listarDependentes() async {
    chamadasDependentes++;
    _lancar(erroDependentes);
    return List.of(dependentes);
  }

  @override
  Future<Dependente> consultarDependente(String alunoId) async {
    _lancar(erroDependentes);
    return dependentes.firstWhere((dependente) => dependente.id == alunoId);
  }

  @override
  Future<List<ProdutoOpcao>> listarProdutosDosDependentes() async {
    chamadasProdutos++;
    _lancar(erroProdutos);
    return List.of(produtos);
  }

  @override
  Future<List<Compra>> listarHistorico({
    required String alunoId,
    DateTime? dataInicio,
    DateTime? dataFim,
    String? produtoId,
    int? limite,
  }) async {
    chamadasHistorico.add(
      ChamadaHistorico(
        alunoId: alunoId,
        dataInicio: dataInicio,
        dataFim: dataFim,
        produtoId: produtoId,
        limite: limite,
      ),
    );
    _lancar(erroHistorico);
    final compras = List.of(historico[alunoId] ?? const <Compra>[])
      ..sort((a, b) => b.dataHora.compareTo(a.dataHora));
    return limite == null ? compras : compras.take(limite).toList();
  }

  @override
  Future<Responsavel> atualizarPerfil(AtualizarPerfilInput input) async {
    perfisSalvos.add(input);
    _lancar(erroAtualizarPerfil);
    perfil = Responsavel(
      id: perfil.id,
      nome: input.nome,
      email: perfil.email,
      cpf: perfil.cpf,
      celular: input.celular,
      contatoAlternativoNome: input.contatoAlternativoNome,
      contatoAlternativoCelular: input.contatoAlternativoCelular,
      clienteDesde: perfil.clienteDesde,
      endereco: input.endereco,
    );
    return perfil;
  }

  @override
  Future<Dependente> atualizarDependente({
    required String alunoId,
    required String nome,
    required String serie,
  }) async {
    dependentesSalvos.add((alunoId: alunoId, nome: nome, serie: serie));
    _lancar(erroAtualizarDependente);

    final indice = dependentes.indexWhere(
      (dependente) => dependente.id == alunoId,
    );
    final atual = dependentes[indice];
    final atualizado = Dependente(
      id: atual.id,
      nome: nome,
      instituicao: atual.instituicao,
      anoTurma: serie,
      ativo: atual.ativo,
      saldo: atual.saldo,
      meta: atual.meta,
      limiteSaldoBaixo: atual.limiteSaldoBaixo,
    );
    dependentes = List.of(dependentes)..[indice] = atualizado;
    return atualizado;
  }

  static void _lancar(Object? erro) {
    if (erro == null) return;
    throw erro;
  }
}

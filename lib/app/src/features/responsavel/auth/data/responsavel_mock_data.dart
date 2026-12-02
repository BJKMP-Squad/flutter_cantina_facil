import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/domain/models/compra_recente_model.dart';
import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/domain/models/dependente_model.dart';

import '../domain/models/dependente_cadastro_model.dart';
import '../domain/models/endereco_model.dart';
import '../domain/models/historico_compra_model.dart';
import '../domain/models/perfil_responsavel_model.dart';

/// Dados de exemplo. Troque pelos dados reais (Supabase) depois.
class ResponsavelMockData {
  ResponsavelMockData._();

  // ---------------------------------------------------------------------------
  // HOME (já existente) — resumo, dependentes com saldo e compras recentes
  // ---------------------------------------------------------------------------
  static const String nomeResponsavel = 'Maria Silva';
  static const String telefone = '(11) 99999-1234';
  static const String desde = 'Desde jan/2024';
  static const String resumoFilhos = '2 filhos cadastrados · 2 instituições';

  static const List<DependenteModel> dependentes = [
    DependenteModel(
      id: 'dep-1',
      primeiroNome: 'Lucas',
      nomeCompleto: 'Lucas Silva',
      escolaESerie: 'E.M. Girassol · 3º ano',
      saldo: 28.50,
      meta: 50.00,
      ativo: true,
      saldoBaixo: false,
    ),
    DependenteModel(
      id: 'dep-2',
      primeiroNome: 'Sofia',
      nomeCompleto: 'Sofia Silva',
      escolaESerie: 'Colégio Sol · 2º ano',
      saldo: 4.00,
      meta: 50.00,
      ativo: true,
      saldoBaixo: true,
    ),
  ];

  static final List<CompraRecenteModel> compras = [
    CompraRecenteModel(
      id: 'compra-1',
      nomeItem: 'Cupcake Menta',
      quantidade: 1,
      valorTotal: 8.00,
      nomeDependente: 'Lucas Silva',
      escola: 'E.M. Girassol',
      dataHora: DateTime(2025, 3, 28, 9, 45),
      tipoLanche: TipoLanche.cupcake,
    ),
    CompraRecenteModel(
      id: 'compra-2',
      nomeItem: 'Cookie Misto',
      quantidade: 1,
      valorTotal: 5.00,
      nomeDependente: 'Sofia Silva',
      escola: 'Colégio Sol',
      dataHora: DateTime(2025, 3, 27, 10, 15),
      tipoLanche: TipoLanche.cookie,
    ),
    CompraRecenteModel(
      id: 'compra-3',
      nomeItem: 'Donut Coral',
      quantidade: 1,
      valorTotal: 7.00,
      nomeDependente: 'Lucas Silva',
      escola: 'E.M. Girassol',
      dataHora: DateTime(2025, 3, 26, 9, 40),
      tipoLanche: TipoLanche.donut,
    ),
  ];

  // ---------------------------------------------------------------------------
  // TELAS SECUNDÁRIAS — dados cadastrais, edição e histórico de compras
  // ---------------------------------------------------------------------------
  static const PerfilResponsavelModel perfil = PerfilResponsavelModel(
    nome: 'João Carlos Silva',
    telefonePrincipal: '(11) 99999-1234',
    tipoTelefonePrincipal: 'WhatsApp',
    contatoAlternativo: 'Maria Aparecida Silva',
    telefoneAlternativo: '(11) 98888-5678',
    tipoTelefoneAlternativo: 'Celular',
  );

  static const EnderecoModel endereco = EnderecoModel(
    logradouro: 'Rua das Flores, 142',
    bairro: 'Jardim Primavera',
    cep: '13600-000',
    cidade: 'Araras',
    estado: 'São Paulo',
  );

  static const List<DependenteCadastroModel> dependentesCadastro = [
    DependenteCadastroModel(
      id: 'lucas',
      nome: 'Lucas Silva',
      instituicao: 'E.M. Girassol',
      anoTurma: '3º ano — Turma A',
    ),
    DependenteCadastroModel(
      id: 'sofia',
      nome: 'Sofia Silva',
      instituicao: 'Colégio Sol',
      anoTurma: '1º ano — Turma B',
      saldoBaixo: true,
    ),
  ];

  static final List<HistoricoCompraModel> historicoCompras = [
    HistoricoCompraModel(id: '1', data: DateTime(2025, 3, 28), produto: 'Cupcake Menta', quantidade: 1, valor: 8, dependenteId: 'lucas'),
    HistoricoCompraModel(id: '2', data: DateTime(2025, 3, 27), produto: 'Cookie Misto', quantidade: 1, valor: 5, dependenteId: 'sofia'),
    HistoricoCompraModel(id: '3', data: DateTime(2025, 3, 26), produto: 'Donut Coral', quantidade: 1, valor: 7, dependenteId: 'lucas'),
    HistoricoCompraModel(id: '4', data: DateTime(2025, 3, 25), produto: 'Fatia de Bolo', quantidade: 1, valor: 9, dependenteId: 'sofia'),
    HistoricoCompraModel(id: '5', data: DateTime(2025, 3, 24), produto: 'Pudim Delícia', quantidade: 2, valor: 18, dependenteId: 'lucas'),
    HistoricoCompraModel(id: '6', data: DateTime(2025, 3, 22), produto: 'Cupcake Menta', quantidade: 1, valor: 8, dependenteId: 'sofia'),
    HistoricoCompraModel(id: '7', data: DateTime(2025, 3, 20), produto: 'Cookie Misto', quantidade: 3, valor: 15, dependenteId: 'lucas'),
    HistoricoCompraModel(id: '8', data: DateTime(2025, 3, 18), produto: 'Donut Coral', quantidade: 1, valor: 7, dependenteId: 'sofia'),
    HistoricoCompraModel(id: '9', data: DateTime(2025, 3, 15), produto: 'Cupcake Menta', quantidade: 2, valor: 16, dependenteId: 'lucas'),
    HistoricoCompraModel(id: '10', data: DateTime(2025, 3, 12), produto: 'Fatia de Bolo', quantidade: 1, valor: 9, dependenteId: 'sofia'),
  ];

  // Resumo do relatório de referência (exibido quando nenhum filtro está ativo).
  static const double totalReferencia = 87;
  static const int comprasReferencia = 14;
  static const String favoritoReferencia = 'Cupcake';
}
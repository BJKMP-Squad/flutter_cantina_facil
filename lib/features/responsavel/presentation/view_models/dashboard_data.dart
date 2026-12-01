import '../../../../core/ui/models/status_badge_data.dart';

/// Resumo do responsável exibido na Home.
class ResponsavelSummaryData {
  const ResponsavelSummaryData({
    required this.nome,
    required this.telefone,
    this.contatoAlternativo,
    this.clienteDesde,
  });

  final String nome;
  final String telefone;

  /// Contato alternativo, quando informado.
  final String? contatoAlternativo;
  final String? clienteDesde;
}

/// Card do filho selecionado na Home.
class ChildCardData {
  const ChildCardData({
    required this.nome,
    required this.instituicao,
    required this.anoTurma,
    required this.status,
    required this.saldoFormatado,
    required this.metaFormatada,
    required this.progresso,
    required this.saldoBaixo,
  });

  final String nome;
  final String instituicao;
  final String anoTurma;
  final StatusBadgeData status;
  final String saldoFormatado;
  final String metaFormatada;

  /// Razão saldo/meta entre 0 e 1.
  final double progresso;
  final bool saldoBaixo;
}

/// Resumo de consumo já formatado para a tela de histórico.
class ConsumoResumoData {
  const ConsumoResumoData({
    required this.totalGastoFormatado,
    required this.quantidadeCompras,
    required this.contagemCompras,
    this.produtoFavorito,
  });

  final String totalGastoFormatado;
  final int quantidadeCompras;

  /// `14 compras` / `1 compra`.
  final String contagemCompras;
  final String? produtoFavorito;

  bool get vazio => quantidadeCompras == 0;

  String get produtoFavoritoExibido => produtoFavorito ?? 'Sem consumo';
}

/// Dependente exibido na tela de dados cadastrais.
class DependenteResumoData {
  const DependenteResumoData({
    required this.id,
    required this.nome,
    required this.instituicao,
    required this.anoTurma,
    required this.status,
    required this.saldoFormatado,
  });

  final String id;
  final String nome;
  final String instituicao;
  final String anoTurma;
  final StatusBadgeData status;
  final String saldoFormatado;
}

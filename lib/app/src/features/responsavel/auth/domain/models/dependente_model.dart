class DependenteModel {
  final String id;
  final String primeiroNome;
  final String nomeCompleto;

  /// Ex.: "E.M. Girassol · 3º ano"
  final String escolaESerie;
  final double saldo;
  final double meta;
  final bool ativo;
  final bool saldoBaixo;

  const DependenteModel({
    required this.id,
    required this.primeiroNome,
    required this.nomeCompleto,
    required this.escolaESerie,
    required this.saldo,
    required this.meta,
    required this.ativo,
    required this.saldoBaixo,
  });

  String get inicial =>
      primeiroNome.isEmpty ? '?' : primeiroNome[0].toUpperCase();
}

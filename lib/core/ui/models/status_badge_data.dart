/// Aparência semântica de um status de dependente.
enum StatusTone {
  /// Matrícula ativa e saldo acima do limite.
  ativo,

  /// Ativo, mas com saldo abaixo do limite configurado.
  saldoBaixo,

  /// Matrícula inativa.
  inativo,
}

/// Status já traduzido para a UI.
///
/// [label] é sempre exibido em texto — o status nunca depende só de cor.
class StatusBadgeData {
  const StatusBadgeData({required this.label, required this.tone});

  final String label;
  final StatusTone tone;
}

import 'status_badge_data.dart';

/// Item do seletor horizontal de filhos.
class ChildSelectorItem {
  const ChildSelectorItem({
    required this.id,
    required this.nome,
    required this.saldoFormatado,
    required this.status,
    this.selecionado = false,
  });

  final String id;
  final String nome;
  final String saldoFormatado;
  final StatusBadgeData status;
  final bool selecionado;
}

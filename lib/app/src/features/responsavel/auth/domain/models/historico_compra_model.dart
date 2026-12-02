class HistoricoCompraModel {
  const HistoricoCompraModel({
    required this.id,
    required this.data,
    required this.produto,
    required this.quantidade,
    required this.valor,
    required this.dependenteId,
  });

  final String id;
  final DateTime data;
  final String produto;
  final int quantidade;
  final double valor;
  final String dependenteId;

  HistoricoCompraModel copyWith({
    String? id,
    DateTime? data,
    String? produto,
    int? quantidade,
    double? valor,
    String? dependenteId,
  }) {
    return HistoricoCompraModel(
      id: id ?? this.id,
      data: data ?? this.data,
      produto: produto ?? this.produto,
      quantidade: quantidade ?? this.quantidade,
      valor: valor ?? this.valor,
      dependenteId: dependenteId ?? this.dependenteId,
    );
  }
}

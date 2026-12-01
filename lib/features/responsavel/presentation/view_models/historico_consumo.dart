import '../../domain/entities/compra.dart';
import '../../domain/entities/resumo_consumo.dart';

/// Resultado do histórico: lista já ordenada + resumo calculado no app.
///
/// O resumo nunca vem do banco: é recalculado a partir da lista para que lista
/// e agregados não divirjam quando o filtro muda.
class HistoricoConsumo {
  const HistoricoConsumo({required this.compras, required this.resumo});

  factory HistoricoConsumo.fromCompras(List<Compra> compras) =>
      HistoricoConsumo(
        compras: List.unmodifiable(compras),
        resumo: ResumoConsumo.fromCompras(compras),
      );

  final List<Compra> compras;
  final ResumoConsumo resumo;

  bool get vazio => compras.isEmpty;
}

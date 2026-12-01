import 'compra_dto.dart';
import 'json_fields.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/money.dart';

/// JSON devolvido por `fn_historico_gastos_aluno`.
class HistoricoDto {
  const HistoricoDto({
    required this.totalGasto,
    required this.quantidadeCompras,
    required this.compras,
  });

  factory HistoricoDto.fromMap(Map<String, dynamic> map) => HistoricoDto(
    totalGasto: dinheiro(map, 'total_gasto'),
    quantidadeCompras: inteiro(map, 'quantidade_compras'),
    compras: _compras(map['compras']),
  );

  final Money totalGasto;
  final int quantidadeCompras;
  final List<CompraDto> compras;

  static List<CompraDto> _compras(Object? valor) {
    if (valor is! List) return const [];
    return valor
        .whereType<Map>()
        .map((item) => CompraDto.fromMap(item.cast<String, dynamic>()))
        .toList();
  }
}

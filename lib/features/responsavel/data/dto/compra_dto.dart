import 'item_compra_dto.dart';
import 'json_fields.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/money.dart';

/// Item de `compras[]` no JSON de `fn_historico_gastos_aluno`.
class CompraDto {
  const CompraDto({
    required this.id,
    required this.dataHora,
    required this.alunoId,
    required this.alunoNome,
    required this.instituicao,
    required this.total,
    this.itens = const [],
  });

  factory CompraDto.fromMap(Map<String, dynamic> map) => CompraDto(
    id: texto(map, 'id_venda') ?? '',
    dataHora:
        dataHoraJson(map, 'data') ?? DateTime.fromMillisecondsSinceEpoch(0),
    alunoId: texto(map, 'id_aluno') ?? '',
    alunoNome: texto(map, 'nome_aluno') ?? '',
    instituicao: texto(map, 'unidade') ?? '',
    total: dinheiro(map, 'total'),
    itens: _itens(map['itens']),
  );

  final String id;
  final DateTime dataHora;
  final String alunoId;
  final String alunoNome;
  final String instituicao;
  final Money total;
  final List<ItemCompraDto> itens;

  static List<ItemCompraDto> _itens(Object? valor) {
    if (valor is! List) return const [];
    return valor
        .whereType<Map>()
        .map((item) => ItemCompraDto.fromMap(item.cast<String, dynamic>()))
        .toList();
  }
}

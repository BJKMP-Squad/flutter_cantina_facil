import 'json_fields.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/money.dart';

/// Item dentro de `compras[].itens[]` do JSON de histórico.
class ItemCompraDto {
  const ItemCompraDto({
    required this.produtoNome,
    required this.quantidade,
    required this.precoUnitario,
    required this.total,
    this.emoji,
  });

  factory ItemCompraDto.fromMap(Map<String, dynamic> map) => ItemCompraDto(
    produtoNome: texto(map, 'produto') ?? '',
    emoji: texto(map, 'emoji'),
    quantidade: inteiro(map, 'quantidade'),
    precoUnitario: dinheiro(map, 'preco_unitario'),
    total: dinheiro(map, 'total'),
  );

  final String produtoNome;
  final String? emoji;
  final int quantidade;
  final Money precoUnitario;
  final Money total;
}

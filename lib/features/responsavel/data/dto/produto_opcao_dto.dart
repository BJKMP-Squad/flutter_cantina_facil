import 'json_fields.dart';

/// Linha de `fn_listar_produtos_dos_dependentes`.
class ProdutoOpcaoDto {
  const ProdutoOpcaoDto({required this.id, required this.nome, this.emoji});

  factory ProdutoOpcaoDto.fromMap(Map<String, dynamic> map) => ProdutoOpcaoDto(
    id: texto(map, 'id_produto') ?? '',
    nome: texto(map, 'nome') ?? '',
    emoji: texto(map, 'emoji'),
  );

  final String id;
  final String nome;
  final String? emoji;
}

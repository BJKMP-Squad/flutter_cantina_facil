import 'json_fields.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/money.dart';

/// Linha de `fn_listar_meus_dependentes` / `fn_consultar_dados_dependente`.
class DependenteDto {
  const DependenteDto({
    required this.idAluno,
    required this.nomeAluno,
    required this.unidade,
    required this.serie,
    required this.ativo,
    required this.saldo,
    required this.metaSaldo,
    required this.limiteSaldoBaixo,
  });

  factory DependenteDto.fromMap(Map<String, dynamic> map) => DependenteDto(
    idAluno: texto(map, 'id_aluno') ?? '',
    nomeAluno: texto(map, 'nome_aluno') ?? '',
    unidade: textoOuVazio(map, 'unidade'),
    serie: textoOuVazio(map, 'serie'),
    ativo: booleano(map, 'ativo'),
    saldo: dinheiro(map, 'saldo'),
    metaSaldo: dinheiro(map, 'meta_saldo'),
    limiteSaldoBaixo: dinheiro(map, 'limite_saldo_baixo'),
  );

  final String idAluno;
  final String nomeAluno;
  final String unidade;
  final String serie;
  final bool ativo;
  final Money saldo;
  final Money metaSaldo;
  final Money limiteSaldoBaixo;
}

import 'json_fields.dart';

/// Linha de `fn_obter_meu_perfil` / `fn_atualizar_meu_perfil`.
class ResponsavelDto {
  const ResponsavelDto({
    required this.id,
    required this.nome,
    this.email,
    this.cpf,
    this.celular,
    this.nomeContatoAlternativo,
    this.celularContatoAlternativo,
    this.logradouro,
    this.numero,
    this.bairro,
    this.cep,
    this.cidade,
    this.estado,
    this.complemento,
    this.criadoEm,
  });

  factory ResponsavelDto.fromMap(Map<String, dynamic> map) => ResponsavelDto(
    id: texto(map, 'id') ?? '',
    nome: texto(map, 'nome') ?? '',
    email: texto(map, 'email'),
    cpf: texto(map, 'cpf'),
    celular: texto(map, 'celular'),
    nomeContatoAlternativo: texto(map, 'nome_contato_alternativo'),
    celularContatoAlternativo: texto(map, 'celular_contato_alternativo'),
    logradouro: texto(map, 'endereco'),
    numero: texto(map, 'num_end'),
    bairro: texto(map, 'bairro'),
    cep: texto(map, 'cep'),
    cidade: texto(map, 'cidade'),
    estado: texto(map, 'estado'),
    complemento: texto(map, 'complemento'),
    criadoEm: dataHoraJson(map, 'criado_em'),
  );

  final String id;
  final String nome;
  final String? email;
  final String? cpf;
  final String? celular;
  final String? nomeContatoAlternativo;
  final String? celularContatoAlternativo;
  final String? logradouro;
  final String? numero;
  final String? bairro;
  final String? cep;
  final String? cidade;
  final String? estado;
  final String? complemento;
  final DateTime? criadoEm;

  /// `true` quando nenhum campo de endereço veio preenchido.
  bool get semEndereco =>
      logradouro == null &&
      numero == null &&
      bairro == null &&
      cep == null &&
      cidade == null &&
      estado == null &&
      complemento == null;
}

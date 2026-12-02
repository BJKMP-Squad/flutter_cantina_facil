class EnderecoModel {
  const EnderecoModel({
    required this.logradouro,
    required this.bairro,
    required this.cep,
    required this.cidade,
    required this.estado,
    this.complemento = '',
  });

  final String logradouro;
  final String bairro;
  final String cep;
  final String cidade;
  final String estado;
  final String complemento;

  String get complementoExibicao =>
      complemento.trim().isEmpty ? 'Não informado' : complemento;

  EnderecoModel copyWith({
    String? logradouro,
    String? bairro,
    String? cep,
    String? cidade,
    String? estado,
    String? complemento,
  }) {
    return EnderecoModel(
      logradouro: logradouro ?? this.logradouro,
      bairro: bairro ?? this.bairro,
      cep: cep ?? this.cep,
      cidade: cidade ?? this.cidade,
      estado: estado ?? this.estado,
      complemento: complemento ?? this.complemento,
    );
  }
}

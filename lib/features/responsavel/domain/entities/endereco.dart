/// Endereço do responsável. Todos os campos são opcionais no banco.
class Endereco {
  const Endereco({
    this.logradouro,
    this.numero,
    this.bairro,
    this.cep,
    this.cidade,
    this.estado,
    this.complemento,
  });

  static const Endereco vazio = Endereco();

  final String? logradouro;
  final String? numero;
  final String? bairro;
  final String? cep;
  final String? cidade;

  /// UF com 2 letras.
  final String? estado;
  final String? complemento;

  /// `true` quando nenhum campo tem conteúdo além de espaços.
  bool get estaVazio =>
      _vazio(logradouro) &&
      _vazio(numero) &&
      _vazio(bairro) &&
      _vazio(cep) &&
      _vazio(cidade) &&
      _vazio(estado) &&
      _vazio(complemento);

  static bool _vazio(String? value) => (value?.trim() ?? '').isEmpty;
}

class PerfilResponsavelModel {
  const PerfilResponsavelModel({
    required this.nome,
    required this.telefonePrincipal,
    required this.tipoTelefonePrincipal,
    required this.contatoAlternativo,
    required this.telefoneAlternativo,
    required this.tipoTelefoneAlternativo,
  });

  final String nome;
  final String telefonePrincipal;
  final String tipoTelefonePrincipal;
  final String contatoAlternativo;
  final String telefoneAlternativo;
  final String tipoTelefoneAlternativo;

  PerfilResponsavelModel copyWith({
    String? nome,
    String? telefonePrincipal,
    String? tipoTelefonePrincipal,
    String? contatoAlternativo,
    String? telefoneAlternativo,
    String? tipoTelefoneAlternativo,
  }) {
    return PerfilResponsavelModel(
      nome: nome ?? this.nome,
      telefonePrincipal: telefonePrincipal ?? this.telefonePrincipal,
      tipoTelefonePrincipal: tipoTelefonePrincipal ?? this.tipoTelefonePrincipal,
      contatoAlternativo: contatoAlternativo ?? this.contatoAlternativo,
      telefoneAlternativo: telefoneAlternativo ?? this.telefoneAlternativo,
      tipoTelefoneAlternativo:
          tipoTelefoneAlternativo ?? this.tipoTelefoneAlternativo,
    );
  }
}

import 'endereco.dart';

/// Campos que o responsável pode alterar no próprio perfil.
///
/// Email, CPF, papel e vínculo não entram aqui: a RPC usa allowlist de colunas.
class AtualizarPerfilInput {
  const AtualizarPerfilInput({
    required this.nome,
    required this.celular,
    this.contatoAlternativoNome,
    this.contatoAlternativoCelular,
    this.endereco,
  });

  final String nome;
  final String celular;
  final String? contatoAlternativoNome;
  final String? contatoAlternativoCelular;
  final Endereco? endereco;
}

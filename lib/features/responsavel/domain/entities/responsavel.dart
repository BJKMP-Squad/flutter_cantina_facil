import 'endereco.dart';

/// Perfil do responsável autenticado.
///
/// `id`, `email`, `cpf`, `clienteDesde` e o vínculo com os dependentes são
/// somente leitura; o restante é editável via RPC.
class Responsavel {
  const Responsavel({
    required this.id,
    required this.nome,
    this.email,
    this.cpf,
    this.celular,
    this.contatoAlternativoNome,
    this.contatoAlternativoCelular,
    this.clienteDesde,
    this.endereco,
  });

  final String id;
  final String nome;
  final String? email;
  final String? cpf;
  final String? celular;
  final String? contatoAlternativoNome;
  final String? contatoAlternativoCelular;
  final DateTime? clienteDesde;
  final Endereco? endereco;

  /// Primeiro termo do nome, usado na saudação da Home.
  String get primeiroNome {
    final partes = nome.trim().split(RegExp(r'\s+'));
    return partes.isEmpty ? '' : partes.first;
  }
}

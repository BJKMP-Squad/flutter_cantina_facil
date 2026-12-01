import '../../domain/entities/atualizar_perfil_input.dart';
import '../../domain/entities/endereco.dart';
import '../../domain/entities/responsavel.dart';

/// Campos editáveis do perfil.
///
/// A página mantém os `TextEditingController`, mas a conversão para o input da
/// RPC fica aqui para ser testada isoladamente. A validação fica em
/// `presentation/validators/perfil_form_validator.dart`, sobre `Validatorless`.
class PerfilFormData {
  const PerfilFormData({
    required this.nome,
    required this.celular,
    this.contatoAlternativoNome,
    this.contatoAlternativoCelular,
    this.endereco,
  });

  factory PerfilFormData.fromResponsavel(Responsavel responsavel) {
    return PerfilFormData(
      nome: responsavel.nome,
      celular: responsavel.celular ?? '',
      contatoAlternativoNome: responsavel.contatoAlternativoNome,
      contatoAlternativoCelular: responsavel.contatoAlternativoCelular,
      endereco: responsavel.endereco,
    );
  }

  final String nome;
  final String celular;
  final String? contatoAlternativoNome;
  final String? contatoAlternativoCelular;
  final Endereco? endereco;

  /// Endereço sem nenhum campo preenchido é enviado como `null`.
  AtualizarPerfilInput toInput() {
    final enderecoNormalizado = (endereco?.estaVazio ?? true) ? null : endereco;
    return AtualizarPerfilInput(
      nome: nome.trim(),
      celular: celular.trim(),
      contatoAlternativoNome: _vazio(contatoAlternativoNome)
          ? null
          : contatoAlternativoNome!.trim(),
      contatoAlternativoCelular: _vazio(contatoAlternativoCelular)
          ? null
          : contatoAlternativoCelular!.trim(),
      endereco: enderecoNormalizado,
    );
  }

  PerfilFormData copyWith({
    String? nome,
    String? celular,
    String? contatoAlternativoNome,
    String? contatoAlternativoCelular,
    Endereco? endereco,
  }) {
    return PerfilFormData(
      nome: nome ?? this.nome,
      celular: celular ?? this.celular,
      contatoAlternativoNome:
          contatoAlternativoNome ?? this.contatoAlternativoNome,
      contatoAlternativoCelular:
          contatoAlternativoCelular ?? this.contatoAlternativoCelular,
      endereco: endereco ?? this.endereco,
    );
  }

  static bool _vazio(String? value) => (value?.trim() ?? '').isEmpty;
}

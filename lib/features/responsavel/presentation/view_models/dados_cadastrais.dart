import '../../domain/entities/dependente.dart';
import '../../domain/entities/responsavel.dart';

/// Dados da tela de dados cadastrais já agregados (perfil + dependentes).
class DadosCadastrais {
  const DadosCadastrais({required this.responsavel, required this.dependentes});

  final Responsavel responsavel;
  final List<Dependente> dependentes;

  bool get semDependentes => dependentes.isEmpty;
}

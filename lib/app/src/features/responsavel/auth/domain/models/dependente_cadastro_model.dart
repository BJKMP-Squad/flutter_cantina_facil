class DependenteCadastroModel {
  const DependenteCadastroModel({
    required this.id,
    required this.nome,
    required this.instituicao,
    required this.anoTurma,
    this.ativo = true,
    this.saldoBaixo = false,
  });

  final String id;
  final String nome;
  final String instituicao;
  final String anoTurma;
  final bool ativo;
  final bool saldoBaixo;

  String get inicial => nome.isEmpty ? '?' : nome.trim()[0].toUpperCase();

  DependenteCadastroModel copyWith({
    String? id,
    String? nome,
    String? instituicao,
    String? anoTurma,
    bool? ativo,
    bool? saldoBaixo,
  }) {
    return DependenteCadastroModel(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      instituicao: instituicao ?? this.instituicao,
      anoTurma: anoTurma ?? this.anoTurma,
      ativo: ativo ?? this.ativo,
      saldoBaixo: saldoBaixo ?? this.saldoBaixo,
    );
  }
}

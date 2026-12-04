class Unidade {
  final String id;
  final String nome;
  final String? endereco;

  const Unidade({required this.id, required this.nome, this.endereco});

  @override
  bool operator ==(Object other) => other is Unidade && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

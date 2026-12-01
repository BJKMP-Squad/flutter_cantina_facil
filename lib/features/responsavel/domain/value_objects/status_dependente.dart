/// Situação derivada de um dependente a partir do saldo e da matrícula.
enum StatusDependente {
  /// Matrícula ativa e saldo no limite ou acima.
  ativo,

  /// Matrícula ativa, mas saldo abaixo do limite configurado.
  saldoBaixo,

  /// Matrícula inativa.
  inativo,
}

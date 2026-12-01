import '../value_objects/money.dart';
import '../value_objects/status_dependente.dart';

/// Aluno vinculado ao responsável autenticado.
///
/// Todos os valores vêm das RPCs escopadas por `auth.uid()`; a entidade não
/// sabe nada sobre Supabase.
class Dependente {
  const Dependente({
    required this.id,
    required this.nome,
    required this.instituicao,
    required this.anoTurma,
    required this.ativo,
    required this.saldo,
    required this.meta,
    required this.limiteSaldoBaixo,
  });

  final String id;
  final String nome;
  final String instituicao;
  final String anoTurma;
  final bool ativo;
  final Money saldo;
  final Money meta;
  final Money limiteSaldoBaixo;

  /// `true` quando o saldo está estritamente abaixo do limite configurado.
  bool get saldoBaixo => saldo.compareTo(limiteSaldoBaixo) < 0;

  /// Inativo tem precedência: um aluno sem matrícula nunca aparece como ativo
  /// só porque o saldo está baixo.
  StatusDependente get status {
    if (!ativo) return StatusDependente.inativo;
    return saldoBaixo ? StatusDependente.saldoBaixo : StatusDependente.ativo;
  }

  /// Razão saldo/meta limitada a 0–1; meta zero não divide por zero.
  double get progressoMeta {
    if (meta.isZero || meta.isNegative) return 0;
    return (saldo.centavos / meta.centavos).clamp(0.0, 1.0).toDouble();
  }
}

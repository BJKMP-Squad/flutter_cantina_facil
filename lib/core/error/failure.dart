/// Categorias de erro que a camada de dados traduz para a apresentação.
enum FailureKind {
  /// Sem sessão válida (`auth.uid()` nulo ou token expirado).
  auth,

  /// Autenticado, mas sem vínculo/permissão para o recurso.
  forbidden,

  /// Falha de rede, socket ou timeout.
  network,

  /// Recurso inexistente.
  notFound,

  /// Dados inválidos; a mensagem vem da validação.
  validation,

  /// RPC/coluna ausente: banco atrás do app.
  migrationMissing,

  /// Qualquer outro erro não classificado.
  unknown,
}

/// Erro de domínio, independente de Flutter/Supabase.
///
/// A camada de dados converte `PostgrestException`, `SocketException` etc. em
/// um [Failure]; a apresentação só lê [kind] e [message].
class Failure implements Exception {
  const Failure._(this.kind, this.message);

  const Failure.auth()
    : this._(FailureKind.auth, 'Sua sessão expirou. Entre novamente.');

  const Failure.forbidden()
    : this._(
        FailureKind.forbidden,
        'Você não tem permissão para acessar estes dados.',
      );

  const Failure.network()
    : this._(
        FailureKind.network,
        'Sem conexão. Verifique sua internet e tente novamente.',
      );

  const Failure.notFound()
    : this._(FailureKind.notFound, 'Não encontramos esses dados.');

  const Failure.migrationMissing()
    : this._(
        FailureKind.migrationMissing,
        'O app precisa ser atualizado. Fale com o suporte.',
      );

  const Failure.unknown()
    : this._(FailureKind.unknown, 'Algo deu errado. Tente novamente.');

  const Failure.validation(String message)
    : this._(FailureKind.validation, message);

  final FailureKind kind;
  final String message;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Failure && other.kind == kind && other.message == message;

  @override
  int get hashCode => Object.hash(kind, message);

  @override
  String toString() => 'Failure(${kind.name}): $message';
}

/// Converte um erro arbitrário de `AsyncValue` em [Failure] para a UI.
///
/// Providers de dados já propagam `Failure`; este helper existe para os casos
/// em que o widget recebe `Object` e não deve vazar `dynamic` para a tela.
Failure failureFrom(Object error) =>
    error is Failure ? error : const Failure.unknown();

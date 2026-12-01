import '../../../../core/error/failure.dart';

/// Política de retry dos providers de leitura.
///
/// O padrão do Riverpod 3 é retry infinito para qualquer erro, o que esconderia
/// erros de permissão e atrasaria a tela de erro. Aqui só falhas de rede
/// tentam novamente, no máximo duas vezes, com espera crescente.
Duration? retryOnNetwork(int retryCount, Object error) {
  if (error is! Failure || error.kind != FailureKind.network) return null;
  if (retryCount >= 2) return null;
  return Duration(milliseconds: 300 * (retryCount + 1));
}

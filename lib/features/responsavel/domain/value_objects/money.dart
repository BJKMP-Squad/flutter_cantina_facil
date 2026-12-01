import '../../../../core/formatters/brl_formatter.dart' as brl;

/// Valor monetário em centavos.
///
/// Nenhum valor de domínio usa `double`: a conversão acontece apenas na borda
/// (`fromReais`/`parse`) e o restante opera com inteiros.
class Money implements Comparable<Money> {
  const Money.fromCentavos(this.centavos);

  /// Converte reais em centavos, arredondando para o centavo mais próximo.
  factory Money.fromReais(num reais) =>
      Money.fromCentavos((reais * 100).round());

  /// Interpreta texto em pt-BR (`R$ 1.234,56`, `28,50`) ou com ponto decimal
  /// (`1234.56`).
  ///
  /// Ponto isolado seguido de exatamente três dígitos é tratado como separador
  /// de milhar (`1.234` → 123400 centavos). Mais de duas casas decimais são
  /// arredondadas para cima quando a terceira casa é 5 ou mais.
  factory Money.parse(String value) {
    var text = value.trim();
    if (text.isEmpty) {
      throw const FormatException('Valor vazio.');
    }

    var negative = false;
    if (text.startsWith('(') && text.endsWith(')')) {
      negative = true;
      text = text.substring(1, text.length - 1).trim();
    }
    if (text.startsWith('-')) {
      negative = true;
      text = text.substring(1).trim();
    } else if (text.startsWith('+')) {
      text = text.substring(1).trim();
    }

    text = text.replaceAll(RegExp(r'[^0-9,.]'), '');
    if (!text.contains(RegExp(r'\d'))) {
      throw FormatException('Valor inválido: "$value".');
    }

    final String normalizado;
    if (text.contains(',')) {
      normalizado = text.replaceAll('.', '').replaceAll(',', '.');
    } else {
      final partes = text.split('.');
      if (partes.length > 2) {
        final ultima = partes.removeLast();
        normalizado = ultima.length <= 2
            ? '${partes.join()}.$ultima'
            : '${partes.join()}$ultima';
      } else if (partes.length == 2) {
        normalizado = partes[1].length == 3 ? partes.join() : text;
      } else {
        normalizado = text;
      }
    }

    final partes = normalizado.split('.');
    final inteiro = int.tryParse(partes.first.isEmpty ? '0' : partes.first);
    if (inteiro == null) {
      throw FormatException('Valor inválido: "$value".');
    }

    var centavos = inteiro * 100;
    if (partes.length > 1) {
      final fracao = partes[1];
      centavos += int.parse(fracao.padRight(2, '0').substring(0, 2));
      if (fracao.length > 2 && int.parse(fracao[2]) >= 5) {
        centavos += 1;
      }
    }

    return Money.fromCentavos(negative ? -centavos : centavos);
  }

  static const Money zero = Money.fromCentavos(0);

  final int centavos;

  bool get isZero => centavos == 0;
  bool get isNegative => centavos < 0;

  Money operator +(Money other) =>
      Money.fromCentavos(centavos + other.centavos);

  Money operator -(Money other) =>
      Money.fromCentavos(centavos - other.centavos);

  Money operator *(int factor) => Money.fromCentavos(centavos * factor);

  @override
  int compareTo(Money other) => centavos.compareTo(other.centavos);

  /// `R$ 1.234,56`
  String formatBrl() => brl.formatBrl(centavos);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Money && other.centavos == centavos;

  @override
  int get hashCode => centavos.hashCode;

  @override
  String toString() => 'Money($centavos)';
}

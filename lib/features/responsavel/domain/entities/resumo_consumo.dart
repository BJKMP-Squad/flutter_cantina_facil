import '../value_objects/money.dart';
import 'compra.dart';

/// Agregados de consumo calculados no app a partir do histórico recebido.
///
/// O cálculo fica no domínio para que histórico, home e testes usem a mesma
/// regra de produto favorito.
class ResumoConsumo {
  const ResumoConsumo({
    required this.totalGasto,
    required this.quantidadeCompras,
    required this.produtoFavorito,
  });

  /// Soma dos totais; favorito = maior quantidade somada, empate pelo maior
  /// valor e, se ainda empatar, o primeiro produto encontrado.
  factory ResumoConsumo.fromCompras(List<Compra> compras) {
    var total = Money.zero;
    final quantidades = <String, int>{};
    final valores = <String, Money>{};

    for (final compra in compras) {
      total += compra.total;
      for (final item in compra.itens) {
        final nome = item.produtoNome;
        quantidades[nome] = (quantidades[nome] ?? 0) + item.quantidade;
        valores[nome] = (valores[nome] ?? Money.zero) + item.total;
      }
    }

    String? favorito;
    var maiorQuantidade = -1;
    var maiorValor = Money.zero;
    for (final MapEntry(key: nome, value: quantidade) in quantidades.entries) {
      final valor = valores[nome]!;
      if (quantidade > maiorQuantidade ||
          (quantidade == maiorQuantidade && valor.compareTo(maiorValor) > 0)) {
        favorito = nome;
        maiorQuantidade = quantidade;
        maiorValor = valor;
      }
    }

    return ResumoConsumo(
      totalGasto: total,
      quantidadeCompras: compras.length,
      produtoFavorito: favorito,
    );
  }

  final Money totalGasto;
  final int quantidadeCompras;
  final String? produtoFavorito;

  /// `14 compras` / `1 compra`.
  String get contagemExibida =>
      quantidadeCompras == 1 ? '1 compra' : '$quantidadeCompras compras';
}

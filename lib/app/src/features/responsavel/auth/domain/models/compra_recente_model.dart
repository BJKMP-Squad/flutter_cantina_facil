enum TipoLanche { cupcake, cookie, donut, outro }

class CompraRecenteModel {
  final String id;
  final String nomeItem;
  final int quantidade;
  final double valorTotal;
  final String nomeDependente;
  final String escola;
  final DateTime dataHora;
  final TipoLanche tipoLanche;

  const CompraRecenteModel({
    required this.id,
    required this.nomeItem,
    required this.quantidade,
    required this.valorTotal,
    required this.nomeDependente,
    required this.escola,
    required this.dataHora,
    required this.tipoLanche,
  });

  /// "1 unidade" / "2 unidades"
  String get quantidadeTexto =>
      quantidade == 1 ? '1 unidade' : '$quantidade unidades';

  /// "28/03/25 às 09:45"
  String get dataHoraFormatada {
    String dois(int n) => n.toString().padLeft(2, '0');
    final ano = dois(dataHora.year % 100);
    return '${dois(dataHora.day)}/${dois(dataHora.month)}/$ano '
        'às ${dois(dataHora.hour)}:${dois(dataHora.minute)}';
  }
}

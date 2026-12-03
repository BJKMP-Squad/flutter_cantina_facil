enum StatusVenda {
  pendente('Pendente'),
  concluida('Concluída'),
  cancelada('Cancelada');

  final String rotulo;
  const StatusVenda(this.rotulo);
}

class VendaHistorico {
  final String numero; // identificador exibido (ex.: 007903f4)
  final String cliente; // aluno / cliente
  final DateTime data;
  final double valorTotal;
  final StatusVenda status;
  final String? formaPagamento; // ex.: "Crédito em carteira"

  const VendaHistorico({
    required this.numero,
    required this.cliente,
    required this.data,
    required this.valorTotal,
    required this.status,
    this.formaPagamento,
  });
}

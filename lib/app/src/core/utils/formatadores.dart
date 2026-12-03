String _dois(int n) => n.toString().padLeft(2, '0');

/// 9.5 -> "R$ 9,50" | 1234.5 -> "R$ 1.234,50"
String formatarMoeda(double valor) {
  final negativo = valor < 0;
  final partes = valor.abs().toStringAsFixed(2).split('.');
  final inteiro = partes[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => '.',
  );
  return '${negativo ? '-' : ''}R\$ $inteiro,${partes[1]}';
}

/// "03/12/26 às 07:12"
String formatarDataHora(DateTime data) {
  final d = data.toLocal();
  return '${_dois(d.day)}/${_dois(d.month)}/${_dois(d.year % 100)} '
      'às ${_dois(d.hour)}:${_dois(d.minute)}';
}

/// 5.0 -> "5" | 2.5 -> "2,5"
String formatarQuantidade(double q) =>
    q == q.roundToDouble() ? q.toInt().toString() : q.toString().replaceAll('.', ',');

/// Converte texto digitado ("12,50", "1.234,50", "R$ 10") em número.
double? parseValor(String texto) {
  var t = texto.replaceAll('R\$', '').replaceAll(' ', '').trim();
  if (t.isEmpty) return null;
  if (t.contains(',')) {
    t = t.replaceAll('.', '').replaceAll(',', '.');
  }
  return double.tryParse(t);
}
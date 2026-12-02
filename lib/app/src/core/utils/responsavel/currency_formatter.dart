String _comMilhar(String digitos) {
  return digitos.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (match) => '.',
  );
}

/// Formata em Real com centavos: R$ 28,50 / R$ 50,00 / R$ 1.234,00
String formatarReal(double valor) {
  final negativo = valor < 0;
  final partes = valor.abs().toStringAsFixed(2).split('.');
  final sinal = negativo ? '-' : '';
  return '${sinal}R\$ ${_comMilhar(partes[0])},${partes[1]}';
}

/// Formata em Real sem centavos: R$ 0 / R$ 50
String formatarRealInteiro(double valor) {
  final negativo = valor < 0;
  final sinal = negativo ? '-' : '';
  return '${sinal}R\$ ${_comMilhar(valor.abs().round().toString())}';
}

/// Progresso do saldo em relação à meta, entre 0.0 e 1.0.
double calcularProgressoMeta(double saldo, double meta) {
  if (meta <= 0) return 0;
  return (saldo / meta).clamp(0.0, 1.0).toDouble();
}
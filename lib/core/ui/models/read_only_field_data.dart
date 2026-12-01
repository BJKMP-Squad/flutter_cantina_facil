/// Par rótulo/valor de um campo somente leitura.
class ReadOnlyFieldData {
  const ReadOnlyFieldData({
    required this.label,
    this.value,
    this.placeholder = 'Não informado',
  });

  final String label;
  final String? value;
  final String placeholder;

  /// `true` quando o valor é nulo ou só espaços.
  bool get isEmpty => (value?.trim() ?? '').isEmpty;

  /// Valor exibido, com [placeholder] quando vazio.
  String get displayValue => isEmpty ? placeholder : value!.trim();
}

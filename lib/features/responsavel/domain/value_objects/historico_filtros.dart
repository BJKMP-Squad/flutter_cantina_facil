import '../validators/historico_validators.dart';

/// Filtros do histórico.
///
/// O período é opcional, mas sempre completo (`dataInicio` e `dataFim`) e em
/// ordem — qualquer construção inválida lança `ArgumentError`. As datas são
/// normalizadas para o início do dia porque a RPC recebe `date`.
class HistoricoFiltros {
  HistoricoFiltros({
    this.alunoId,
    DateTime? dataInicio,
    DateTime? dataFim,
    this.produtoId,
  }) : dataInicio = _normalizar(dataInicio),
       dataFim = _normalizar(dataFim) {
    final erro = validarPeriodo(this.dataInicio, this.dataFim);
    if (erro != null) throw ArgumentError(erro);
  }

  /// `null` = todos os filhos.
  final String? alunoId;
  final DateTime? dataInicio;
  final DateTime? dataFim;

  /// `null` = todos os produtos.
  final String? produtoId;

  bool get estaVazio => alunoId == null && produtoId == null && !temPeriodo;

  bool get temPeriodo => dataInicio != null || dataFim != null;

  bool get periodoCompleto => dataInicio != null && dataFim != null;

  /// Mesmo contrato do `copyWith` de `freezed`: omitir preserva, passar `null`
  /// limpa. Limpar só uma das datas lança `ArgumentError`.
  HistoricoFiltros copyWith({
    Object? alunoId = _naoInformado,
    Object? dataInicio = _naoInformado,
    Object? dataFim = _naoInformado,
    Object? produtoId = _naoInformado,
  }) {
    return HistoricoFiltros(
      alunoId: identical(alunoId, _naoInformado)
          ? this.alunoId
          : alunoId as String?,
      dataInicio: identical(dataInicio, _naoInformado)
          ? this.dataInicio
          : dataInicio as DateTime?,
      dataFim: identical(dataFim, _naoInformado)
          ? this.dataFim
          : dataFim as DateTime?,
      produtoId: identical(produtoId, _naoInformado)
          ? this.produtoId
          : produtoId as String?,
    );
  }

  HistoricoFiltros limpar() => HistoricoFiltros();

  static DateTime? _normalizar(DateTime? value) =>
      value == null ? null : DateTime(value.year, value.month, value.day);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HistoricoFiltros &&
          other.alunoId == alunoId &&
          other.dataInicio == dataInicio &&
          other.dataFim == dataFim &&
          other.produtoId == produtoId;

  @override
  int get hashCode => Object.hash(alunoId, dataInicio, dataFim, produtoId);
}

const Object _naoInformado = Object();

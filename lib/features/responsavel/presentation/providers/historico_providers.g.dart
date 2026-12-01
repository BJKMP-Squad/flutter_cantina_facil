// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'historico_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Filtros aplicados ao histórico. Estado síncrono, sem efeito colateral.

@ProviderFor(HistoricoFiltrosController)
final historicoFiltrosProvider = HistoricoFiltrosControllerProvider._();

/// Filtros aplicados ao histórico. Estado síncrono, sem efeito colateral.
final class HistoricoFiltrosControllerProvider
    extends $NotifierProvider<HistoricoFiltrosController, HistoricoFiltros> {
  /// Filtros aplicados ao histórico. Estado síncrono, sem efeito colateral.
  HistoricoFiltrosControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'historicoFiltrosProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$historicoFiltrosControllerHash();

  @$internal
  @override
  HistoricoFiltrosController create() => HistoricoFiltrosController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HistoricoFiltros value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HistoricoFiltros>(value),
    );
  }
}

String _$historicoFiltrosControllerHash() =>
    r'96ffef5b89a8f312c460da5866e13789ee814203';

/// Filtros aplicados ao histórico. Estado síncrono, sem efeito colateral.

abstract class _$HistoricoFiltrosController
    extends $Notifier<HistoricoFiltros> {
  HistoricoFiltros build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<HistoricoFiltros, HistoricoFiltros>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HistoricoFiltros, HistoricoFiltros>,
              HistoricoFiltros,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Produtos já comprados pelos filhos, usados no filtro do histórico.

@ProviderFor(produtosDisponiveis)
final produtosDisponiveisProvider = ProdutosDisponiveisProvider._();

/// Produtos já comprados pelos filhos, usados no filtro do histórico.

final class ProdutosDisponiveisProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ProdutoOpcao>>,
          List<ProdutoOpcao>,
          FutureOr<List<ProdutoOpcao>>
        >
    with
        $FutureModifier<List<ProdutoOpcao>>,
        $FutureProvider<List<ProdutoOpcao>> {
  /// Produtos já comprados pelos filhos, usados no filtro do histórico.
  ProdutosDisponiveisProvider._()
    : super(
        from: null,
        argument: null,
        retry: retryOnNetwork,
        name: r'produtosDisponiveisProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$produtosDisponiveisHash();

  @$internal
  @override
  $FutureProviderElement<List<ProdutoOpcao>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ProdutoOpcao>> create(Ref ref) {
    return produtosDisponiveis(ref);
  }
}

String _$produtosDisponiveisHash() =>
    r'fc7df60ffe5f2f085804f03b7b9b7c7d101e9660';

/// Histórico já ordenado + resumo recalculado no app.
///
/// "Todos os filhos" consulta cada aluno e mescla no app, porque a RPC exige
/// `p_id_aluno`; o resumo e a ordenação saem de uma única lista.

@ProviderFor(historico)
final historicoProvider = HistoricoProvider._();

/// Histórico já ordenado + resumo recalculado no app.
///
/// "Todos os filhos" consulta cada aluno e mescla no app, porque a RPC exige
/// `p_id_aluno`; o resumo e a ordenação saem de uma única lista.

final class HistoricoProvider
    extends
        $FunctionalProvider<
          AsyncValue<HistoricoConsumo>,
          HistoricoConsumo,
          FutureOr<HistoricoConsumo>
        >
    with $FutureModifier<HistoricoConsumo>, $FutureProvider<HistoricoConsumo> {
  /// Histórico já ordenado + resumo recalculado no app.
  ///
  /// "Todos os filhos" consulta cada aluno e mescla no app, porque a RPC exige
  /// `p_id_aluno`; o resumo e a ordenação saem de uma única lista.
  HistoricoProvider._()
    : super(
        from: null,
        argument: null,
        retry: retryOnNetwork,
        name: r'historicoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$historicoHash();

  @$internal
  @override
  $FutureProviderElement<HistoricoConsumo> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<HistoricoConsumo> create(Ref ref) {
    return historico(ref);
  }
}

String _$historicoHash() => r'cc46d5b3fd22864355196e8b4eef0991c5d09a35';

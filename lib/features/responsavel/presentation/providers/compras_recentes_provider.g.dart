// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compras_recentes_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Compras recentes do filho selecionado.

@ProviderFor(comprasRecentes)
final comprasRecentesProvider = ComprasRecentesProvider._();

/// Compras recentes do filho selecionado.

final class ComprasRecentesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Compra>>,
          List<Compra>,
          FutureOr<List<Compra>>
        >
    with $FutureModifier<List<Compra>>, $FutureProvider<List<Compra>> {
  /// Compras recentes do filho selecionado.
  ComprasRecentesProvider._()
    : super(
        from: null,
        argument: null,
        retry: retryOnNetwork,
        name: r'comprasRecentesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$comprasRecentesHash();

  @$internal
  @override
  $FutureProviderElement<List<Compra>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Compra>> create(Ref ref) {
    return comprasRecentes(ref);
  }
}

String _$comprasRecentesHash() => r'4d71e25f24c1877caa6b1b162085fcebdcd3a788';

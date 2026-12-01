// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dependentes_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Filhos vinculados ao responsável autenticado.

@ProviderFor(dependentes)
final dependentesProvider = DependentesProvider._();

/// Filhos vinculados ao responsável autenticado.

final class DependentesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Dependente>>,
          List<Dependente>,
          FutureOr<List<Dependente>>
        >
    with $FutureModifier<List<Dependente>>, $FutureProvider<List<Dependente>> {
  /// Filhos vinculados ao responsável autenticado.
  DependentesProvider._()
    : super(
        from: null,
        argument: null,
        retry: retryOnNetwork,
        name: r'dependentesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dependentesHash();

  @$internal
  @override
  $FutureProviderElement<List<Dependente>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Dependente>> create(Ref ref) {
    return dependentes(ref);
  }
}

String _$dependentesHash() => r'a20829bba141f75e1914fdea4a1d2d385504086d';

/// Filho selecionado nas telas do responsável.
///
/// Preserva a escolha enquanto a lista é recarregada e cai para o primeiro
/// filho quando a seleção some (lista vazia ou vínculo removido).

@ProviderFor(FilhoSelecionado)
final filhoSelecionadoProvider = FilhoSelecionadoProvider._();

/// Filho selecionado nas telas do responsável.
///
/// Preserva a escolha enquanto a lista é recarregada e cai para o primeiro
/// filho quando a seleção some (lista vazia ou vínculo removido).
final class FilhoSelecionadoProvider
    extends $NotifierProvider<FilhoSelecionado, String?> {
  /// Filho selecionado nas telas do responsável.
  ///
  /// Preserva a escolha enquanto a lista é recarregada e cai para o primeiro
  /// filho quando a seleção some (lista vazia ou vínculo removido).
  FilhoSelecionadoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filhoSelecionadoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filhoSelecionadoHash();

  @$internal
  @override
  FilhoSelecionado create() => FilhoSelecionado();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$filhoSelecionadoHash() => r'99e81e62be8b5b5aeb0088bc63f6d90eb49e9a50';

/// Filho selecionado nas telas do responsável.
///
/// Preserva a escolha enquanto a lista é recarregada e cai para o primeiro
/// filho quando a seleção some (lista vazia ou vínculo removido).

abstract class _$FilhoSelecionado extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

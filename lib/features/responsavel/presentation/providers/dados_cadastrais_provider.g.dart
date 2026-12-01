// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dados_cadastrais_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Perfil + dependentes da tela de dados cadastrais.

@ProviderFor(dadosCadastrais)
final dadosCadastraisProvider = DadosCadastraisProvider._();

/// Perfil + dependentes da tela de dados cadastrais.

final class DadosCadastraisProvider
    extends
        $FunctionalProvider<
          AsyncValue<DadosCadastrais>,
          DadosCadastrais,
          FutureOr<DadosCadastrais>
        >
    with $FutureModifier<DadosCadastrais>, $FutureProvider<DadosCadastrais> {
  /// Perfil + dependentes da tela de dados cadastrais.
  DadosCadastraisProvider._()
    : super(
        from: null,
        argument: null,
        retry: retryOnNetwork,
        name: r'dadosCadastraisProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dadosCadastraisHash();

  @$internal
  @override
  $FutureProviderElement<DadosCadastrais> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DadosCadastrais> create(Ref ref) {
    return dadosCadastrais(ref);
  }
}

String _$dadosCadastraisHash() => r'65a50f266003623dd4d513a82e2dba2de4c76b98';

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'responsavel_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Repositório real, montado sobre o cliente Supabase da sessão.
///
/// Testes substituem este provider por um fake; nenhum widget importa a
/// implementação de dados diretamente.

@ProviderFor(responsavelRepository)
final responsavelRepositoryProvider = ResponsavelRepositoryProvider._();

/// Repositório real, montado sobre o cliente Supabase da sessão.
///
/// Testes substituem este provider por um fake; nenhum widget importa a
/// implementação de dados diretamente.

final class ResponsavelRepositoryProvider
    extends
        $FunctionalProvider<
          ResponsavelRepository,
          ResponsavelRepository,
          ResponsavelRepository
        >
    with $Provider<ResponsavelRepository> {
  /// Repositório real, montado sobre o cliente Supabase da sessão.
  ///
  /// Testes substituem este provider por um fake; nenhum widget importa a
  /// implementação de dados diretamente.
  ResponsavelRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'responsavelRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$responsavelRepositoryHash();

  @$internal
  @override
  $ProviderElement<ResponsavelRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ResponsavelRepository create(Ref ref) {
    return responsavelRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ResponsavelRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ResponsavelRepository>(value),
    );
  }
}

String _$responsavelRepositoryHash() =>
    r'f9aeb4c810ca0f530574ace5f1c1bbff2c9e4463';

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessao_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Liga a sessão do Supabase ao `SessaoListenable` observado pelo roteador.

@ProviderFor(sessao)
final sessaoProvider = SessaoProvider._();

/// Liga a sessão do Supabase ao `SessaoListenable` observado pelo roteador.

final class SessaoProvider
    extends
        $FunctionalProvider<
          SessaoListenable,
          SessaoListenable,
          SessaoListenable
        >
    with $Provider<SessaoListenable> {
  /// Liga a sessão do Supabase ao `SessaoListenable` observado pelo roteador.
  SessaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessaoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessaoHash();

  @$internal
  @override
  $ProviderElement<SessaoListenable> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SessaoListenable create(Ref ref) {
    return sessao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessaoListenable value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessaoListenable>(value),
    );
  }
}

String _$sessaoHash() => r'68f92a4d159568505eee6ce61edba9798ca8df1e';

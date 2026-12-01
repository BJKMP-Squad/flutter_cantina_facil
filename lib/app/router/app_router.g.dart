// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_router.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Rotas do responsável.
///
/// A sessão já existente no Supabase é a única fonte de autenticação; login e
/// cadastro estão fora do escopo. Sem sessão, qualquer rota cai em
/// `/sem-sessao`; com sessão, essa rota volta para a Home.

@ProviderFor(appRouter)
final appRouterProvider = AppRouterProvider._();

/// Rotas do responsável.
///
/// A sessão já existente no Supabase é a única fonte de autenticação; login e
/// cadastro estão fora do escopo. Sem sessão, qualquer rota cai em
/// `/sem-sessao`; com sessão, essa rota volta para a Home.

final class AppRouterProvider
    extends $FunctionalProvider<GoRouter, GoRouter, GoRouter>
    with $Provider<GoRouter> {
  /// Rotas do responsável.
  ///
  /// A sessão já existente no Supabase é a única fonte de autenticação; login e
  /// cadastro estão fora do escopo. Sem sessão, qualquer rota cai em
  /// `/sem-sessao`; com sessão, essa rota volta para a Home.
  AppRouterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appRouterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appRouterHash();

  @$internal
  @override
  $ProviderElement<GoRouter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoRouter create(Ref ref) {
    return appRouter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoRouter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoRouter>(value),
    );
  }
}

String _$appRouterHash() => r'b75c151e21577adca260ceb6f52f7703f01838e3';

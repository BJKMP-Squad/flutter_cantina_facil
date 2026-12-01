import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'supabase_providers.g.dart';

/// Cliente Supabase inicializado em `main.dart`.
///
/// Testes substituem este provider por um cliente fake ou, preferencialmente,
/// substituem os providers de dados para não tocar a rede.
@Riverpod(keepAlive: true)
SupabaseClient supabaseClient(Ref ref) => Supabase.instance.client;

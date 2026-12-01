import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Garante que o domínio continua independente de Flutter, Supabase e das
/// camadas de dados/apresentação (constitution, arquitetura em camadas).
void main() {
  test('domain não importa Flutter, Supabase nem outras camadas', () {
    final raiz = Directory('lib/features/responsavel/domain');
    expect(raiz.existsSync(), isTrue, reason: 'pasta do domínio ausente');

    final proibidos = RegExp(
      r'''^\s*(import|export)\s+['"](package:flutter|package:supabase|'''
      r'''[^'"]*(/data/|/presentation/))''',
      multiLine: true,
    );

    final violacoes = <String>[];
    for (final arquivo in raiz.listSync(recursive: true)) {
      if (arquivo is! File || !arquivo.path.endsWith('.dart')) continue;
      final conteudo = arquivo.readAsStringSync();
      if (proibidos.hasMatch(conteudo)) violacoes.add(arquivo.path);
    }

    expect(violacoes, isEmpty, reason: 'imports proibidos em $violacoes');
  });
}

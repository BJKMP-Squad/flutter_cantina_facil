import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/entities/dependente.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/money.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/value_objects/status_dependente.dart';

Dependente _dependente({
  bool ativo = true,
  int saldo = 2850,
  int meta = 5000,
  int limite = 1000,
}) {
  return Dependente(
    id: 'a1',
    nome: 'Lucas',
    instituicao: 'E.M. Girassol',
    anoTurma: '3º ano',
    ativo: ativo,
    saldo: Money.fromCentavos(saldo),
    meta: Money.fromCentavos(meta),
    limiteSaldoBaixo: Money.fromCentavos(limite),
  );
}

void main() {
  group('Dependente.status', () {
    test('ativo quando saldo está no limite ou acima', () {
      expect(_dependente().status, StatusDependente.ativo);
      expect(_dependente(saldo: 1000).status, StatusDependente.ativo);
      expect(_dependente(saldo: 1000).saldoBaixo, isFalse);
    });

    test('saldoBaixo quando ativo e saldo abaixo do limite', () {
      final dependente = _dependente(saldo: 900);
      expect(dependente.saldoBaixo, isTrue);
      expect(dependente.status, StatusDependente.saldoBaixo);
    });

    test('inativo tem precedência sobre saldo baixo', () {
      final dependente = _dependente(ativo: false, saldo: 0);
      expect(dependente.status, StatusDependente.inativo);
      expect(dependente.saldoBaixo, isTrue);
    });
  });

  group('Dependente.progressoMeta', () {
    test('calcula a razão saldo/meta', () {
      expect(_dependente(saldo: 2850, meta: 5000).progressoMeta, 0.57);
    });

    test('limita entre 0 e 1', () {
      expect(_dependente(saldo: 8000, meta: 5000).progressoMeta, 1);
      expect(_dependente(saldo: 0, meta: 5000).progressoMeta, 0);
    });

    test('meta zero não divide por zero', () {
      expect(_dependente(saldo: 100, meta: 0).progressoMeta, 0);
    });
  });
}

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/entities/endereco.dart';

void main() {
  group('Endereco.estaVazio', () {
    test('é verdadeiro quando todos os campos são nulos', () {
      expect(const Endereco().estaVazio, isTrue);
      expect(Endereco.vazio.estaVazio, isTrue);
    });

    test('ignora campos só com espaços', () {
      expect(
        const Endereco(
          logradouro: '   ',
          numero: '',
          bairro: '\t',
          cep: ' ',
          cidade: '',
          estado: '  ',
          complemento: '',
        ).estaVazio,
        isTrue,
      );
    });

    test('é falso quando qualquer campo tem conteúdo', () {
      expect(const Endereco(logradouro: 'Rua das Flores').estaVazio, isFalse);
      expect(const Endereco(numero: '12').estaVazio, isFalse);
      expect(const Endereco(bairro: 'Centro').estaVazio, isFalse);
      expect(const Endereco(cep: '01001000').estaVazio, isFalse);
      expect(const Endereco(cidade: 'São Paulo').estaVazio, isFalse);
      expect(const Endereco(estado: 'SP').estaVazio, isFalse);
      expect(const Endereco(complemento: 'Apto 4').estaVazio, isFalse);
    });
  });
}

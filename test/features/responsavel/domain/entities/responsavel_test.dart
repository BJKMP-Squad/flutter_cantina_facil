import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/entities/endereco.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/responsavel.dart';

Responsavel _responsavel({String nome = 'Maria Silva'}) {
  return Responsavel(
    id: 'u1',
    nome: nome,
    email: 'maria@exemplo.com',
    cpf: '12345678901',
    celular: '11912345678',
    contatoAlternativoNome: 'José',
    contatoAlternativoCelular: '11987654321',
    clienteDesde: DateTime(2025, 2, 1),
    endereco: const Endereco(logradouro: 'Rua das Flores'),
  );
}

void main() {
  test('expõe os dados do perfil', () {
    final responsavel = _responsavel();

    expect(responsavel.id, 'u1');
    expect(responsavel.nome, 'Maria Silva');
    expect(responsavel.email, 'maria@exemplo.com');
    expect(responsavel.cpf, '12345678901');
    expect(responsavel.celular, '11912345678');
    expect(responsavel.contatoAlternativoNome, 'José');
    expect(responsavel.contatoAlternativoCelular, '11987654321');
    expect(responsavel.clienteDesde, DateTime(2025, 2, 1));
    expect(responsavel.endereco?.logradouro, 'Rua das Flores');
  });

  group('primeiroNome', () {
    test('usa o primeiro termo do nome', () {
      expect(_responsavel().primeiroNome, 'Maria');
    });

    test('remove espaços extras', () {
      expect(_responsavel(nome: '  Ana   Beatriz Souza ').primeiroNome, 'Ana');
    });

    test('nome de um termo continua inteiro', () {
      expect(_responsavel(nome: 'Ana').primeiroNome, 'Ana');
    });
  });
}

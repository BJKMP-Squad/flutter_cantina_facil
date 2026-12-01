import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/entities/atualizar_perfil_input.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/endereco.dart';

void main() {
  test('carrega apenas os campos editáveis', () {
    final input = AtualizarPerfilInput(
      nome: 'Maria Silva',
      celular: '11912345678',
      contatoAlternativoNome: 'José',
      contatoAlternativoCelular: '11987654321',
      endereco: const Endereco(logradouro: 'Rua das Flores', numero: '12'),
    );

    expect(input.nome, 'Maria Silva');
    expect(input.celular, '11912345678');
    expect(input.contatoAlternativoNome, 'José');
    expect(input.contatoAlternativoCelular, '11987654321');
    expect(input.endereco?.logradouro, 'Rua das Flores');
  });

  test('contatos alternativos e endereço são opcionais', () {
    const input = AtualizarPerfilInput(nome: 'Maria', celular: '11912345678');

    expect(input.contatoAlternativoNome, isNull);
    expect(input.contatoAlternativoCelular, isNull);
    expect(input.endereco, isNull);
  });
}

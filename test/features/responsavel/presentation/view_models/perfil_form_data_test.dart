import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/entities/endereco.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/responsavel.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/view_models/perfil_form_data.dart';

Responsavel _responsavel({String? celular}) => Responsavel(
  id: 'u1',
  nome: 'Maria Silva',
  celular: celular ?? '11912345678',
  contatoAlternativoNome: 'José',
  contatoAlternativoCelular: '11987654321',
  endereco: const Endereco(
    logradouro: 'Rua das Flores',
    numero: '120',
    bairro: 'Centro',
    cep: '01001000',
    cidade: 'São Paulo',
    estado: 'SP',
  ),
);

void main() {
  group('PerfilFormData.fromResponsavel', () {
    test('copia os campos editáveis, sem email/cpf/id', () {
      final form = PerfilFormData.fromResponsavel(_responsavel());

      expect(form.nome, 'Maria Silva');
      expect(form.celular, '11912345678');
      expect(form.contatoAlternativoNome, 'José');
      expect(form.endereco?.logradouro, 'Rua das Flores');
    });

    test('celular nulo vira string vazia para o campo', () {
      final responsavel = Responsavel(id: 'u1', nome: 'Ana');
      expect(PerfilFormData.fromResponsavel(responsavel).celular, '');
    });
  });

  group('toInput', () {
    test('apara espaços e mantém endereço preenchido', () {
      final form = PerfilFormData.fromResponsavel(_responsavel())
          .copyWith(nome: '  Maria Souza  ');

      final input = form.toInput();

      expect(input.nome, 'Maria Souza');
      expect(input.celular, '11912345678');
      expect(input.endereco?.logradouro, 'Rua das Flores');
    });

    test('contatos opcionais vazios viram null', () {
      const form = PerfilFormData(
        nome: 'Ana',
        celular: '1134567890',
        contatoAlternativoNome: '   ',
        contatoAlternativoCelular: '',
      );

      final input = form.toInput();

      expect(input.contatoAlternativoNome, isNull);
      expect(input.contatoAlternativoCelular, isNull);
    });

    test('endereço sem nenhum campo vira null', () {
      const form = PerfilFormData(
        nome: 'Ana',
        celular: '1134567890',
        endereco: Endereco(),
      );

      expect(form.toInput().endereco, isNull);
    });
  });

  group('copyWith', () {
    test('troca apenas o campo informado', () {
      final original = PerfilFormData.fromResponsavel(_responsavel());
      final copia = original.copyWith(celular: '11999998888');

      expect(copia.celular, '11999998888');
      expect(copia.nome, original.nome);
      expect(copia.endereco, original.endereco);
    });
  });
}

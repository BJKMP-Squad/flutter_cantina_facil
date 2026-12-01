import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_cantina_facil/features/responsavel/domain/entities/endereco.dart';
import 'package:flutter_cantina_facil/features/responsavel/domain/entities/responsavel.dart';
import 'package:flutter_cantina_facil/features/responsavel/presentation/validators/perfil_form_validator.dart';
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
  group('validarPerfil', () {
    test('perfil completo é válido, normalizando telefone e CEP', () {
      final form = PerfilFormData.fromResponsavel(_responsavel());

      expect(validarPerfil(form), isEmpty);
    });

    test('acumula erros por campo', () {
      const form = PerfilFormData(
        nome: '',
        celular: '123',
        contatoAlternativoCelular: 'abc',
        endereco: Endereco(cep: '123', estado: 'S'),
      );

      final erros = validarPerfil(form);

      expect(
        erros.keys,
        containsAll([
          'nome',
          'celular',
          'contatoAlternativoCelular',
          'cep',
          'estado',
        ]),
      );
    });

    test('campos opcionais vazios não geram erro', () {
      const form = PerfilFormData(nome: 'Ana', celular: '1134567890');

      expect(validarPerfil(form), isEmpty);
    });

    test('celular vazio é erro obrigatório', () {
      const form = PerfilFormData(nome: 'Ana', celular: '');

      expect(validarPerfil(form)['celular'], isNotNull);
    });

    test('endereço com UF minúscula continua válido', () {
      const form = PerfilFormData(
        nome: 'Ana',
        celular: '1134567890',
        endereco: Endereco(cep: '01001-000', estado: 'sp'),
      );

      expect(validarPerfil(form), isEmpty);
    });
  });
}

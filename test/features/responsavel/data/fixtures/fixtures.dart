import 'dart:convert';
import 'dart:io';

String lerFixture(String nome) =>
    File('test/features/responsavel/data/fixtures/$nome').readAsStringSync();

List<Map<String, dynamic>> lerListaFixture(String nome) =>
    (jsonDecode(lerFixture(nome)) as List).cast<Map<String, dynamic>>();

Map<String, dynamic> lerMapaFixture(String nome) =>
    (jsonDecode(lerFixture(nome)) as Map).cast<String, dynamic>();

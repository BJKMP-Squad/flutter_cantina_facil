import 'package:flutter/material.dart';

import 'package:flutter_cantina_facil/app/src/core/constants/app_routes.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/responsavel/compras_recentes_section.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/responsavel/dependente_detalhe_card.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/responsavel/dependente_seletor_section.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/responsavel/responsavel_bottom_nav.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/responsavel/responsavel_header.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/responsavel/responsavel_info_card.dart';
import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/data/responsavel_mock_data.dart';
import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/domain/models/compra_recente_model.dart';
import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/domain/models/dependente_model.dart';

class ResponsavelHomePage extends StatefulWidget {
  const ResponsavelHomePage({super.key});

  @override
  State<ResponsavelHomePage> createState() => _ResponsavelHomePageState();
}

class _ResponsavelHomePageState extends State<ResponsavelHomePage> {
  final List<DependenteModel> _dependentes = ResponsavelMockData.dependentes;
  final List<CompraRecenteModel> _compras = ResponsavelMockData.compras;

  int _indiceDependente = 0;

  void _mostrarMensagem(String mensagem) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(mensagem)));
  }

  void sairResponsavel(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.home,
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final selecionado = _dependentes[_indiceDependente];
    final saldoBaixo = _dependentes.where((d) => d.saldoBaixo).toList();

    return Scaffold(
      backgroundColor: cs.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ResponsavelHeader(onSair: () => _mostrarMensagem('Sair em breve.')),
                  const SizedBox(height: 20),
                  Text(
                    'Olá, ${ResponsavelMockData.nomeResponsavel}!',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: cs.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const ResponsavelInfoCard(
                    resumoFilhos: ResponsavelMockData.resumoFilhos,
                    telefone: ResponsavelMockData.telefone,
                    desde: ResponsavelMockData.desde,
                  ),
                  const SizedBox(height: 24),
                  DependenteSeletorSection(
                    dependentes: _dependentes,
                    indiceSelecionado: _indiceDependente,
                    onSelecionar: (indice) =>
                        setState(() => _indiceDependente = indice),
                  ),
                  const SizedBox(height: 12),
                  DependenteDetalheCard(
                    dependente: selecionado,
                    avisosSaldoBaixo: saldoBaixo,
                    onRecarregar: () => _mostrarMensagem(
                      'Abrindo WhatsApp para recarregar '
                          '${selecionado.primeiroNome}...',
                    ),
                  ),
                  const SizedBox(height: 24),
                  ComprasRecentesSection(
                    compras: _compras,
                    onVerTudo: () =>
                        Navigator.of(context).pushNamed(AppRoutes.historico),
                    onAjuda: () =>
                        _mostrarMensagem('Abrindo contato da cantina...'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: ResponsavelBottomNav(
        indiceAtual: 0,
        onTap: (indice) => AppRoutes.navegarAba(context, indice, atual: 0),
      ),
    );
  }
}
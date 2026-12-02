import 'package:flutter/material.dart';

import 'responsavel_header.dart';
import 'responsavel_palette.dart';

/// Rótulo pequeno acima de um campo.
class RotuloCampo extends StatelessWidget {
  const RotuloCampo(this.texto, {super.key});
  final String texto;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 6, top: 12),
        child: Text(texto, style: rpText(context, size: 13, color: RP.muted)),
      );
}

/// Campo somente leitura (valor + subtítulo opcional).
class CampoRotulado extends StatelessWidget {
  const CampoRotulado({
    super.key,
    required this.rotulo,
    required this.valor,
    this.subtitulo,
  });

  final String rotulo;
  final String valor;
  final String? subtitulo;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RotuloCampo(rotulo),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: RP.field,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(valor, style: rpText(context, size: 15)),
              if (subtitulo != null) ...[
                const SizedBox(height: 4),
                Text(subtitulo!,
                    style: rpText(context, size: 12, color: RP.muted)),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Card creme com bordas arredondadas.
class CardCreme extends StatelessWidget {
  const CardCreme({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          color: RP.card,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: RP.border),
        ),
        child: child,
      );
}

/// Card de seção com ícone, título e botão de editar.
class SecaoCard extends StatelessWidget {
  const SecaoCard({
    super.key,
    required this.icone,
    required this.titulo,
    required this.onEditar,
    required this.child,
  });

  final IconData icone;
  final String titulo;
  final VoidCallback onEditar;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CardCreme(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icone, color: RP.wine, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Text(titulo,
                    style: rpText(context, size: 17, weight: FontWeight.w800)),
              ),
              BotaoEditar(onTap: onEditar),
            ],
          ),
          child,
        ],
      ),
    );
  }
}

class BotaoEditar extends StatelessWidget {
  const BotaoEditar({super.key, required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: RP.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: RP.border),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: const Padding(
            padding: EdgeInsets.all(9),
            child: Icon(Icons.edit_outlined, color: RP.wine, size: 18),
          ),
        ),
      );
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.texto, required this.saldoBaixo});
  final String texto;
  final bool saldoBaixo;

  @override
  Widget build(BuildContext context) {
    final Color fg = saldoBaixo ? RP.wine : RP.green;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: saldoBaixo ? RP.pinkBg : RP.greenBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!saldoBaixo) ...[
            Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(color: fg, shape: BoxShape.circle)),
            const SizedBox(width: 5),
          ],
          Text(texto,
              style: rpText(context,
                  size: 12, weight: FontWeight.w700, color: fg)),
        ],
      ),
    );
  }
}

class AvatarInicial extends StatelessWidget {
  const AvatarInicial(this.inicial, {super.key, this.tamanho = 44});
  final String inicial;
  final double tamanho;

  @override
  Widget build(BuildContext context) => Container(
        width: tamanho,
        height: tamanho,
        alignment: Alignment.center,
        decoration:
            const BoxDecoration(color: RP.avatar, shape: BoxShape.circle),
        child: Text(inicial,
            style: rpText(context,
                size: tamanho * 0.42, color: RP.wine, weight: FontWeight.w500)),
      );
}

class BotaoPrimario extends StatelessWidget {
  const BotaoPrimario({super.key, required this.texto, required this.onTap, this.icone});
  final String texto;
  final VoidCallback onTap;
  final IconData? icone;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 50,
        child: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: RP.wine,
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          onPressed: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icone != null) ...[Icon(icone, size: 18), const SizedBox(width: 8)],
              Text(texto,
                  style: rpText(context,
                      size: 15, weight: FontWeight.w700, color: Colors.white)),
            ],
          ),
        ),
      );
}

class BotaoSecundario extends StatelessWidget {
  const BotaoSecundario({super.key, required this.texto, required this.onTap, this.icone});
  final String texto;
  final VoidCallback onTap;
  final IconData? icone;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 50,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor: RP.card,
            foregroundColor: RP.wine,
            side: const BorderSide(color: RP.border),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          onPressed: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icone != null) ...[Icon(icone, size: 18), const SizedBox(width: 8)],
              Text(texto,
                  style: rpText(context,
                      size: 15, weight: FontWeight.w700, color: RP.wine)),
            ],
          ),
        ),
      );
}

/// Link "← Voltar" / "← Dados cadastrais".
class LinkVoltar extends StatelessWidget {
  const LinkVoltar(this.texto, {super.key});
  final String texto;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: () => Navigator.of(context).maybePop(),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.arrow_back, color: RP.wine, size: 18),
              const SizedBox(width: 8),
              Text(texto,
                  style: rpText(context,
                      size: 14, weight: FontWeight.w700, color: RP.wine)),
            ],
          ),
        ),
      );
}

/// Estrutura comum das telas de edição.
class FormPageScaffold extends StatelessWidget {
  const FormPageScaffold({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.onSalvar,
    required this.children,
    this.rotuloVoltar = 'Dados cadastrais',
  });

  final String titulo;
  final String subtitulo;
  final String rotuloVoltar;
  final VoidCallback onSalvar;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RP.bg,
      body: SafeArea(
        child: Column(
          children: [
            ResponsavelHeader(onSair: () {  },),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                children: [
                  Align(
                      alignment: Alignment.centerLeft,
                      child: LinkVoltar(rotuloVoltar)),
                  const SizedBox(height: 6),
                  Text(titulo,
                      style: rpText(context, size: 30, weight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(subtitulo,
                      style: rpText(context, size: 14, color: RP.muted)),
                  const SizedBox(height: 22),
                  ...children,
                  const SizedBox(height: 32),
                  BotaoPrimario(texto: 'Salvar alterações', onTap: onSalvar),
                  const SizedBox(height: 12),
                  BotaoSecundario(
                      texto: 'Cancelar',
                      onTap: () => Navigator.of(context).maybePop()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

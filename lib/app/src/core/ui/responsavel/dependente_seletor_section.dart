import 'package:flutter/material.dart';

import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/domain/models/dependente_model.dart';
import 'package:flutter_cantina_facil/app/src/core/utils/responsavel/currency_formatter.dart';

class DependenteSeletorSection extends StatelessWidget {
  final List<DependenteModel> dependentes;
  final int indiceSelecionado;
  final ValueChanged<int> onSelecionar;

  const DependenteSeletorSection({
    super.key,
    required this.dependentes,
    required this.indiceSelecionado,
    required this.onSelecionar,
  });

  Widget _chip(int index) {
    return _DependenteChip(
      dependente: dependentes[index],
      selecionado: index == indiceSelecionado,
      onTap: () => onSelecionar(index),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Até 2 filhos dividem a largura; com mais, a lista rola na horizontal.
    final Widget lista = dependentes.length <= 2
        ? Row(
      children: [
        for (var i = 0; i < dependentes.length; i++) ...[
          if (i > 0) const SizedBox(width: 10),
          Expanded(child: _chip(i)),
        ],
      ],
    )
        : SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < dependentes.length; i++) ...[
            if (i > 0) const SizedBox(width: 10),
            SizedBox(width: 170, child: _chip(i)),
          ],
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Meus filhos',
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: cs.onPrimaryContainer,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'Selecione para acompanhar o crédito.',
          style: textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        lista,
      ],
    );
  }
}

class _DependenteChip extends StatelessWidget {
  final DependenteModel dependente;
  final bool selecionado;
  final VoidCallback onTap;

  const _DependenteChip({
    required this.dependente,
    required this.selecionado,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final String subtitulo;
    final Color corSubtitulo;
    if (selecionado) {
      subtitulo = 'Selecionado';
      corSubtitulo = cs.onSurfaceVariant;
    } else if (dependente.saldoBaixo) {
      subtitulo = '${formatarReal(dependente.saldo)} • baixo';
      corSubtitulo = cs.error;
    } else {
      subtitulo = formatarReal(dependente.saldo);
      corSubtitulo = cs.onSurfaceVariant;
    }

    return Material(
      color: selecionado ? cs.surfaceContainerLow : cs.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: selecionado ? cs.primary : cs.outlineVariant,
          width: selecionado ? 1.6 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor:
                selecionado ? cs.primary : cs.secondaryContainer,
                child: Text(
                  dependente.inicial,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color:
                    selecionado ? cs.onPrimary : cs.onSecondaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dependente.primeiroNome,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: cs.onPrimaryContainer,
                      ),
                    ),
                    Text(
                      subtitulo,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: dependente.saldoBaixo && !selecionado
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: corSubtitulo,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
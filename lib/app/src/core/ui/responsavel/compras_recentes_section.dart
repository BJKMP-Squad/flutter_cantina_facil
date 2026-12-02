import 'package:flutter/material.dart';

import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/domain/models/compra_recente_model.dart';
import 'package:flutter_cantina_facil/app/src/core/utils/responsavel/currency_formatter.dart';

class ComprasRecentesSection extends StatelessWidget {
  final List<CompraRecenteModel> compras;
  final VoidCallback onVerTudo;
  final VoidCallback onAjuda;

  const ComprasRecentesSection({
    super.key,
    required this.compras,
    required this.onVerTudo,
    required this.onAjuda,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Compras recentes',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: cs.onPrimaryContainer,
                ),
              ),
            ),
            InkWell(
              borderRadius: BorderRadius.circular(6),
              onTap: onVerTudo,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                child: Text(
                  'Ver tudo →',
                  style: textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: cs.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final compra in compras) ...[
          _CompraCard(compra: compra),
          const SizedBox(height: 12),
        ],
        const SizedBox(height: 4),
        Center(
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: onAjuda,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.chat_bubble_outline, size: 16, color: cs.primary),
                  const SizedBox(width: 8),
                  Text(
                    'Precisa de ajuda? Fale com a cantina',
                    style: textTheme.bodySmall?.copyWith(color: cs.primary),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CompraCard extends StatelessWidget {
  final CompraRecenteModel compra;

  const _CompraCard({required this.compra});

  String get _emoji => switch (compra.tipoLanche) {
    TipoLanche.cupcake => '🧁',
    TipoLanche.cookie => '🍪',
    TipoLanche.donut => '🍩',
    TipoLanche.outro => '🍽️',
  };

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: cs.surfaceContainer,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: cs.outlineVariant),
                ),
                child: Text(_emoji, style: const TextStyle(fontSize: 24)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      compra.nomeItem,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: cs.onPrimaryContainer,
                      ),
                    ),
                    Text(
                      compra.quantidadeTexto,
                      style: textTheme.bodySmall?.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                formatarReal(compra.valorTotal),
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: cs.onPrimaryContainer,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _LinhaInfo(
            icon: Icons.person_outline,
            texto: '${compra.nomeDependente} · ${compra.escola}',
          ),
          const SizedBox(height: 8),
          _LinhaInfo(icon: Icons.schedule, texto: compra.dataHoraFormatada),
        ],
      ),
    );
  }
}

class _LinhaInfo extends StatelessWidget {
  final IconData icon;
  final String texto;

  const _LinhaInfo({required this.icon, required this.texto});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(icon, size: 16, color: cs.onSurfaceVariant),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            texto,
            style: textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}

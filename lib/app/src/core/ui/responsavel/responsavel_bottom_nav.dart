import 'package:flutter/material.dart';

class ResponsavelBottomNav extends StatelessWidget {
  final int indiceAtual;
  final ValueChanged<int> onTap;

  const ResponsavelBottomNav({
    super.key,
    required this.indiceAtual,
    required this.onTap,
  });

  static const List<_ItemNav> _itens = [
    _ItemNav(icon: Icons.home_outlined, label: 'Home'),
    _ItemNav(icon: Icons.person_outline, label: 'Dados'),
    _ItemNav(icon: Icons.schedule, label: 'Histórico de compras'),
  ];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: cs.surfaceContainerLowest,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        border: Border(top: BorderSide(color: cs.outlineVariant)),
        boxShadow: [
          BoxShadow(
            color: cs.shadow.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
          child: Row(
            children: [
              for (var i = 0; i < _itens.length; i++)
                Expanded(
                  child: _BotaoNav(
                    item: _itens[i],
                    selecionado: i == indiceAtual,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ItemNav {
  final IconData icon;
  final String label;

  const _ItemNav({required this.icon, required this.label});
}

class _BotaoNav extends StatelessWidget {
  final _ItemNav item;
  final bool selecionado;
  final VoidCallback onTap;

  const _BotaoNav({
    required this.item,
    required this.selecionado,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: selecionado ? cs.primary : cs.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selecionado ? cs.primary : cs.outlineVariant,
              ),
            ),
            child: Icon(
              item.icon,
              size: 22,
              color: selecionado ? cs.onPrimary : cs.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: textTheme.labelSmall?.copyWith(
              fontWeight: selecionado ? FontWeight.w800 : FontWeight.w500,
              color: selecionado ? cs.primary : cs.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

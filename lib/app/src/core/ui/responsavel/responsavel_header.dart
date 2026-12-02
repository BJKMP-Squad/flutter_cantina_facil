import 'package:flutter/material.dart';

class ResponsavelHeader extends StatelessWidget {
  final VoidCallback onSair;

  const ResponsavelHeader({super.key, required this.onSair});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Image.asset(
          'lib/assets/images/logo_simbolo.png',
          height: 34,
          errorBuilder: (context, error, stackTrace) => Icon(
            Icons.storefront_outlined,
            size: 34,
            color: cs.primary,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            'Cantina Fácil',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: cs.onPrimaryContainer,
            ),
          ),
        ),
        Material(
          color: cs.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: cs.outlineVariant),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: onSair,
            child: SizedBox(
              width: 40,
              height: 40,
              child: Icon(Icons.logout, size: 20, color: cs.primary),
            ),
          ),
        ),
      ],
    );
  }
}

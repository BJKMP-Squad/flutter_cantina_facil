import 'package:flutter/material.dart';

class ResponsavelInfoCard extends StatelessWidget {
  final String resumoFilhos;
  final String telefone;
  final String desde;

  const ResponsavelInfoCard({
    super.key,
    required this.resumoFilhos,
    required this.telefone,
    required this.desde,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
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
              Icon(Icons.info_outline, size: 22, color: cs.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Informações',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: cs.onPrimaryContainer,
                  ),
                ),
              ),
              Text(
                'RESPONSÁVEL',
                style: textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                  color: cs.onPrimaryContainer,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            resumoFilhos,
            style: textTheme.bodyMedium?.copyWith(color: cs.onSurface),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.phone_outlined, size: 18, color: cs.primary),
              const SizedBox(width: 8),
              Text(
                telefone,
                style: textTheme.bodyMedium?.copyWith(color: cs.onSurface),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  desde,
                  style: textTheme.bodySmall?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

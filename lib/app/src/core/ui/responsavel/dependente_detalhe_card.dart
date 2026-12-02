import 'package:flutter/material.dart';

import 'package:flutter_cantina_facil/app/src/core/constants/app_colors.dart';
import 'package:flutter_cantina_facil/app/src/features/responsavel/auth/domain/models/dependente_model.dart';
import 'package:flutter_cantina_facil/app/src/core/utils/responsavel/currency_formatter.dart';

/// Card do filho selecionado + avisos de saldo baixo logo abaixo.
class DependenteDetalheCard extends StatelessWidget {
  final DependenteModel dependente;

  /// Dependentes com saldo baixo (aparecem como aviso abaixo do card).
  final List<DependenteModel> avisosSaldoBaixo;
  final VoidCallback onRecarregar;

  const DependenteDetalheCard({
    super.key,
    required this.dependente,
    required this.avisosSaldoBaixo,
    required this.onRecarregar,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dependente.nomeCompleto,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: cs.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          dependente.escolaESerie,
                          style: textTheme.bodySmall?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _BadgeStatus(ativo: dependente.ativo),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                'Saldo disponível',
                style: textTheme.bodySmall?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                formatarReal(dependente.saldo),
                style: textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: cs.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: calcularProgressoMeta(
                    dependente.saldo,
                    dependente.meta,
                  ),
                  minHeight: 6,
                  backgroundColor: cs.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(cs.tertiary),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    formatarRealInteiro(0),
                    style: textTheme.labelSmall?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    'Meta: ${formatarReal(dependente.meta)}',
                    style: textTheme.labelSmall?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton.icon(
                  onPressed: onRecarregar,
                  icon: const Icon(Icons.chat_bubble_outline, size: 18),
                  label: const Text('Recarregar via WhatsApp'),
                  style: FilledButton.styleFrom(
                    backgroundColor: cs.primary,
                    foregroundColor: cs.onPrimary,
                    textStyle: textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        for (final aviso in avisosSaldoBaixo) ...[
          const SizedBox(height: 12),
          _AvisoSaldoBaixo(dependente: aviso),
        ],
      ],
    );
  }
}

class _BadgeStatus extends StatelessWidget {
  final bool ativo;

  const _BadgeStatus({required this.ativo});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final brightness = Theme.of(context).brightness;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: ativo
            ? AppColors.ativoFundo(brightness)
            : cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        ativo ? '• Ativo' : '• Inativo',
        style: textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: ativo ? AppColors.ativoTexto(brightness) : cs.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _AvisoSaldoBaixo extends StatelessWidget {
  final DependenteModel dependente;

  const _AvisoSaldoBaixo({required this.dependente});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(Icons.warning_amber_rounded, size: 18, color: cs.error),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            '${dependente.nomeCompleto} · ${dependente.escolaESerie}\n'
                'Saldo baixo: ${formatarReal(dependente.saldo)}.',
            style: textTheme.bodySmall?.copyWith(height: 1.35, color: cs.error),
          ),
        ),
      ],
    );
  }
}

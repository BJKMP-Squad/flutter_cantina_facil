import 'package:flutter/material.dart';

import 'package:flutter_cantina_facil/app/src/core/ui/app_colors.dart';

enum MenuCardEstilo { destaque, normal, perigo }

/// Card de acesso do menu principal.
class MenuCard extends StatelessWidget {
  final String titulo;
  final String? descricao;
  final IconData icone;
  final VoidCallback onTap;
  final MenuCardEstilo estilo;

  const MenuCard({
    super.key,
    required this.titulo,
    required this.icone,
    required this.onTap,
    this.descricao,
    this.estilo = MenuCardEstilo.normal,
  });

  @override
  Widget build(BuildContext context) {
    final destaque = estilo == MenuCardEstilo.destaque;
    final perigo = estilo == MenuCardEstilo.perigo;

    final corFundo = destaque ? AppColors.primary : AppColors.surface;
    final corTexto =
    destaque ? Colors.white : (perigo ? AppColors.danger : AppColors.text);
    final corIcone =
    destaque ? Colors.white : (perigo ? AppColors.danger : AppColors.primary);
    final corIconeFundo = destaque
        ? Colors.white.withOpacity(0.18)
        : (perigo ? AppColors.danger.withOpacity(0.1) : AppColors.chip);
    final corBorda = destaque
        ? Colors.transparent
        : (perigo ? AppColors.danger.withOpacity(0.35) : AppColors.cardBorder);

    return Material(
      color: corFundo,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: corBorda),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: corIconeFundo,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icone, size: 28, color: corIcone),
              ),
              const SizedBox(height: 14),
              Text(
                titulo,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: corTexto,
                ),
              ),
              if (descricao != null) ...[
                const SizedBox(height: 4),
                Text(
                  descricao!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    color: destaque
                        ? Colors.white.withOpacity(0.85)
                        : AppColors.text.withOpacity(0.65),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

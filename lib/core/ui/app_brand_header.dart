import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_spacing.dart';

/// Marca no topo das telas: logo, nome e ação de sair.
class AppBrandHeader extends StatelessWidget {
  const AppBrandHeader({super.key, required this.onLogout});

  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Image.asset(
          'assets/images/logo_cantina_facil.png',
          width: 41,
          height: 36,
          fit: BoxFit.contain,
          excludeFromSemantics: true,
        ),
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: Text(
            'Cantina Fácil',
            style: theme.textTheme.titleMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const Spacer(),
        IconButton(
          tooltip: 'Sair',
          onPressed: onLogout,
          icon: const Icon(Icons.logout),
        ),
      ],
    );
  }
}

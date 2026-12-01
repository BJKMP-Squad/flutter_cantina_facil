import 'package:material_ui/material_ui.dart';

import '../../core/ui/app_empty_state.dart';
import '../theme/app_spacing.dart';

/// Mostrada quando não há sessão do Supabase.
///
/// Login/cadastro estão fora do escopo desta entrega, então a tela apenas
/// orienta o responsável a entrar pelo app da cantina.
class SemSessaoPage extends StatelessWidget {
  const SemSessaoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screen),
          child: Center(
            child: SingleChildScrollView(
              child: AppEmptyState(
                icon: Icons.lock_outline,
                title: 'Sessão necessária',
                message:
                    'Entre pelo app da cantina para acessar os dados do '
                    'responsável.',
              ),
            ),
          ),
        ),
      ),
    );
  }
}

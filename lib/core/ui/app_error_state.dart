import 'package:material_ui/material_ui.dart';

import '../error/failure.dart';
import 'app_empty_state.dart';

/// Estado de erro com a mensagem do [Failure] e ação de tentar novamente.
class AppErrorState extends StatelessWidget {
  const AppErrorState({
    super.key,
    required this.failure,
    required this.onRetry,
  });

  final Failure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      icon: Icons.error_outline,
      iconColor: Theme.of(context).colorScheme.error,
      title: 'Não foi possível carregar',
      message: failure.message,
      actionLabel: 'Tentar novamente',
      onAction: onRetry,
    );
  }
}

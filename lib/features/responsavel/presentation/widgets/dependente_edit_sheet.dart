import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/experimental/mutation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/error/failure.dart';
import '../mutations/dependente_mutations.dart';
import '../validators/form_validators.dart';
import '../view_models/dashboard_data.dart';

/// Bottom sheet de edição de nome e série de um dependente.
class DependenteEditSheet extends ConsumerStatefulWidget {
  const DependenteEditSheet({super.key, required this.dependente});

  final DependenteResumoData dependente;

  @override
  ConsumerState<DependenteEditSheet> createState() =>
      _DependenteEditSheetState();
}

class _DependenteEditSheetState extends ConsumerState<DependenteEditSheet> {
  late final TextEditingController _nome;
  late final TextEditingController _serie;

  String? _erroNome;
  String? _erroSerie;

  @override
  void initState() {
    super.initState();
    _nome = TextEditingController(text: widget.dependente.nome);
    _serie = TextEditingController(text: widget.dependente.anoTurma);
  }

  @override
  void dispose() {
    _nome.dispose();
    _serie.dispose();
    super.dispose();
  }

  Future<void> _salvar() async {
    FocusScope.of(context).unfocus();

    final erroNome = nomeValidator()(_nome.text);
    final erroSerie = serieValidator()(_serie.text);
    setState(() {
      _erroNome = erroNome;
      _erroSerie = erroSerie;
    });
    if (erroNome != null || erroSerie != null) return;

    final salvo = await salvarDependente(
      ref,
      alunoId: widget.dependente.id,
      nome: _nome.text.trim(),
      serie: _serie.text.trim(),
    );
    if (!mounted) return;
    if (salvo != null) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final estado = ref.watch(salvarDependenteMutation);
    final salvando = estado.isPending;
    final erro = switch (estado) {
      MutationError(:final error) => failureFrom(error).message,
      _ => null,
    };

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screen,
          AppSpacing.sm,
          AppSpacing.screen,
          AppSpacing.screen,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Editar dependente',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  tooltip: 'Fechar',
                  onPressed: salvando
                      ? null
                      : () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              key: const ValueKey('dependente-nome'),
              controller: _nome,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'Nome',
                errorText: _erroNome,
              ),
            ),
            const SizedBox(height: AppSpacing.inline),
            TextField(
              key: const ValueKey('dependente-serie'),
              controller: _serie,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'Série / turma',
                errorText: _erroSerie,
              ),
            ),
            if (erro != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                erro,
                style: theme.textTheme.bodySmall?.copyWith(color: colors.error),
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            FilledButton(
              onPressed: salvando ? null : _salvar,
              child: salvando
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Salvar alterações'),
            ),
          ],
        ),
      ),
    );
  }
}

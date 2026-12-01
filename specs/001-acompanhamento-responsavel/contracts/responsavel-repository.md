# Contrato — `ResponsavelRepository` e view models

**Feature**: `001-acompanhamento-responsavel`

## 1. Interface de domínio

`lib/features/responsavel/domain/repositories/responsavel_repository.dart`

```dart
abstract interface class ResponsavelRepository {
  Future<Responsavel> obterPerfil();

  Future<List<Dependente>> listarDependentes();

  Future<Dependente> consultarDependente(String alunoId);

  Future<List<ProdutoOpcao>> listarProdutosDosDependentes();

  Future<List<Compra>> listarHistorico({
    required String alunoId,
    DateTime? dataInicio,
    DateTime? dataFim,
    String? produtoId,
    int? limite,
  });

  Future<Responsavel> atualizarPerfil(AtualizarPerfilInput input);

  Future<Dependente> atualizarDependente({
    required String alunoId,
    required String nome,
    required String serie,
  });
}
```

Regras:
- `domain` não importa `supabase_flutter`, `flutter` nem DTOs.
- Erros de infraestrutura são convertidos em `Failure` (`Failure.auth`, `Failure.network`, `Failure.notFound`, `Failure.validation`, `Failure.unknown`).
- `listarHistorico` com `produtoId` retorna apenas os itens do produto e totais filtrados (ver contrato RPC §6).
- Lista vazia é sucesso, não erro.

## 2. Implementação

`lib/features/responsavel/data/repositories/supabase_responsavel_repository.dart`

- Depende de `SupabaseClient` e de `SupabaseResponsavelDataSource`.
- Mapeia `PostgrestException`:
  - `P0001` + `not_authenticated` → `Failure.auth`
  - `P0001` + `not_authorized` → `Failure.forbidden`
  - `P0001` + `invalid_*` → `Failure.validation(message)`
  - `PGRST202` → `Failure.migrationMissing`
  - rede/socket → `Failure.network`
  - demais → `Failure.unknown`
- Nunca loga payloads com dados pessoais.

## 3. View models (presentation)

Imutáveis, sem Flutter/Supabase/DTO.

| View model | Campos |
|---|---|
| `ResponsavelSummaryData` | nome, telefone, clienteDesde Formatado |
| `ChildSelectorItem` | id, nome, saldoFormatado, status, selecionado |
| `ChildCardData` | nome, instituicao, anoTurma, status, saldo, meta, progresso (0–1), saldoBaixo |
| `StatusBadgeData` | label, tipo (`ativo`/`saldoBaixo`/`inativo`) |
| `ReadOnlyFieldData` | label, valor, placeholder |
| `PurchaseCardData` | produto, emoji, aluno, dataFormatada, quantidade, valorFormatado |
| `ConsumoResumoData` | totalGasto, quantidadeCompras, produtoFavorito |
| `FilterOption` | id, label |
| `DadosCadastraisData` | responsavel, endereco, dependentes |
| `PerfilFormData` | campos editáveis + erros de validação |

## 4. Widgets e contrato de props

Widgets visuais não recebem `WidgetRef`. Exemplos:

```dart
class AppChildSelector extends StatelessWidget {
  const AppChildSelector({
    super.key,
    required this.items,
    required this.onSelected,
  });

  final List<ChildSelectorItem> items;
  final ValueChanged<String> onSelected;
}
```

- Toda ação é `VoidCallback`/`ValueChanged`.
- Estados de tela são widgets separados (`AppLoadingState`, `AppEmptyState`, `AppErrorState`).
- Nenhum widget visual formata moeda/data manualmente; recebe string já formatada ou `Money`.

## 5. Navegação

`lib/app/router/app_router.dart`

| Rota | Branch | Página |
|---|---|---|
| `/inicio` | 0 | `HomePage` |
| `/dados` | 1 | `DadosCadastraisPage` |
| `/historico` | 2 | `HistoricoPage` |

- `StatefulShellRoute.indexedStack` preserva estado.
- Redirecionamento para `/inicio` quando não há sessão; `SessionGate` cobre o caso sem sessão.
- `context.go`/`context.push` apenas em callbacks de página, nunca em widgets visuais.

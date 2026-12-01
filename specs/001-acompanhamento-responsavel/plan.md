# Implementation Plan: Acompanhamento do Responsável

**Branch**: `001-acompanhamento-responsavel` (worktree: `feature/esdras-ui-01`) | **Date**: 2026-11-30 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/001-acompanhamento-responsavel/spec.md`

## Summary

Entregar as três telas do responsável (Home, Dados cadastrais, Histórico de compras) em Flutter com Clean Architecture, Riverpod 3 + codegen e `go_router`. O acesso a dados será feito por RPCs `SECURITY DEFINER` no Supabase, escopadas por `auth.uid()`; o schema real foi descoberto e está em [schema.md](./schema.md). A migração de banco (colunas de perfil, meta/limite, correção de vínculo, RPCs e endurecimento de RLS) é pré-requisito da integração real.

Decisões técnicas completas em [research.md](./research.md). Modelo de dados em [data-model.md](./data-model.md). Contratos em [contracts/](./contracts/). Roteiro de validação em [quickstart.md](./quickstart.md).

## Technical Context

**Language/Version**: Dart 3.14.0 / Flutter 3.50.1 (SDK `^3.13.3`)

**Primary Dependencies**:
- `flutter_riverpod ^3.5.0`, `riverpod_annotation ^4.0.8` (codegen)
- Mutations: API nativa do Riverpod 3.5 (`Mutation`/`MutationState`). `riverpod_mutations_generator` é inviável (ver `research.md` D3).
- `supabase_flutter ^2.18.3`
- `go_router ^18.1.4`
- `intl ^0.20.3`
- `freezed_annotation ^3.1.0`, `json_annotation ^4.12.0`
- Dev: `riverpod_generator ^4.0.10`, `build_runner ^2.17.1`, `freezed`, `json_serializable`

**Storage**: Supabase Postgres (`hlsbvsznkbscldncafwr`), acesso somente por RPC (contrato em `contracts/supabase-rpc.md`). Sem `select` direto em tabelas sensíveis.

**Testing**: `flutter_test`; unit para `Money`/agregação/filtros/mappers, widget tests com `ProviderScope` + repositório fake, fixtures JSON das RPCs. Sem rede nos testes.

**Target Platform**: Android e Web (plataformas já scaffolded). Layout de referência 390×~2500, mobile-first.

**Project Type**: mobile-app Flutter (single project)

**Performance Goals**:
- Home renderiza dados em até 2 s após a carga (SC-002).
- Filtros recalculam em até 2 s (SC-003).
- Sem jank perceptível ao alternar abas (IndexedStack).

**Constraints**:
- Tema claro único; tokens exatos do Figma; zero `Color(0x...)` fora do tema.
- pt-BR; BRL e datas formatados com `intl`.
- Escala de texto 200% sem overflow; contraste AA; alvos ≥48dp.
- `flutter analyze` comparado ao baseline de 10 `deprecated_member_use`.
- Credenciais via `--dart-define` (`SUPABASE_URL`, `SUPABASE_ANON_KEY`); `.env` fora do Git.

**Scale/Scope**: 3 telas, ~14 widgets reutilizáveis, 8 providers, 3 mutations, 1 migração aditiva + 1 migração de RLS. Dados de demo: 1 responsável, 2 dependentes, 3 compras, 4 produtos.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Princípio | Cumprimento | Evidência |
|---|---|---|
| I. Clean Architecture | PASS | `features/responsavel/{domain,data,presentation}`; domain puro; data é o único que importa `supabase_flutter`. |
| II. Riverpod 3 + codegen | PASS | `@riverpod` em todos os providers; telas `ConsumerWidget`/`ConsumerStatefulWidget`; sem `ChangeNotifier`. |
| III. Mutations isoladas | PASS | `presentation/mutations/`; `Mutation<T>` nativa do Riverpod 3.5; sem `isLoading` manual. |
| IV. Widgets desacoplados | PASS | `core/ui/*` + `features/.../widgets`; sem `_buildX()`; widgets visuais sem `WidgetRef`. |
| V. Material 3 first | PASS | `Card`, `NavigationBar`, `FilledButton`, `TextFormField`, `showDatePicker`, `DropdownButtonFormField`; custom só para status/produto. |
| VI. Tema light-only | PASS | `app/theme` com `ColorScheme` explícito + `ThemeExtension`; tokens centralizados. |
| VII. Supabase único | **PASS com gate** | Acesso só via repositório/RPC; escopo por `auth.uid()`; RLS endurecido na Fase 0 **após aprovação**. |
| VIII. Verificação | PASS | `build_runner`, `flutter analyze` vs baseline, `flutter test` no fim de cada fase. |
| IX. pt-BR/acessibilidade | PASS | `intl`, semântica, contraste, 200%. |
| X. YAGNI | PASS | Sem login/recarga/PDF/criação de compra/dark mode. |

**Gate de banco**: a migração de endurecimento de RLS remove policies `USING (true)` e pode afetar o PDV. Sem aprovação explícita, a feature não pode declarar SC-008; a implementação de UI pode avançar com fake data source.

**Pós-design (Phase 1)**: reavaliado; nenhuma violação nova. `riverpod_mutations_generator` se mostrou incompatível com o toolchain (analyzer), então as mutations usam a API nativa do Riverpod 3.5, confinada em `presentation/mutations/` (`research.md` D3, decisão aprovada).

## Project Structure

### Documentation (this feature)

```text
specs/001-acompanhamento-responsavel/
├── spec.md
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── schema.md
├── context.md
├── design.md
├── prompt-speckit.md
├── checklists/
│   └── requirements.md
└── contracts/
    ├── supabase-rpc.md
    └── responsavel-repository.md
```

### Source Code (repository root)

```text
lib/
├── main.dart                         # Supabase.initialize (dart-define) + ProviderScope
├── app/
│   ├── app.dart                      # MaterialApp.router
│   ├── router/app_router.dart        # go_router + StatefulShellRoute.indexedStack
│   └── theme/
│       ├── app_theme.dart
│       ├── app_color_scheme.dart
│       ├── app_semantic_colors.dart  # ThemeExtension
│       ├── app_typography.dart
│       ├── app_spacing.dart
│       └── app_shapes.dart
├── core/
│   ├── error/failure.dart
│   ├── formatters/brl_formatter.dart
│   ├── formatters/date_formatter.dart
│   ├── supabase/supabase_providers.dart
│   └── ui/
│       ├── models/                   # view models imutáveis
│       ├── app_brand_header.dart
│       ├── app_card.dart
│       ├── app_section_header.dart
│       ├── app_status_chip.dart
│       ├── app_child_selector.dart
│       ├── app_balance_progress.dart
│       ├── app_purchase_card.dart
│       ├── app_purchase_list.dart
│       ├── app_read_only_field.dart
│       ├── app_editable_section_header.dart
│       ├── app_filter_panel.dart
│       ├── app_empty_state.dart
│       ├── app_error_state.dart
│       ├── app_loading_state.dart
│       ├── app_help_link.dart
│       └── app_bottom_nav.dart
└── features/responsavel/
    ├── domain/
    │   ├── entities/{responsavel,aluno,compra,endereco,resumo_consumo,produto_opcao}.dart
    │   ├── value_objects/{money,status_dependente,historico_filtros}.dart
    │   └── repositories/responsavel_repository.dart
    ├── data/
    │   ├── dto/...
    │   ├── datasources/supabase_responsavel_data_source.dart
    │   ├── repositories/supabase_responsavel_repository.dart
    │   └── mappers/...
    └── presentation/
        ├── providers/                # @riverpod
        ├── mutations/                # Mutation<T> nativa (Riverpod 3.5)
        ├── mappers/                  # domain -> view model
        ├── pages/{home_page,dados_cadastrais_page,historico_page}.dart
        └── widgets/
```

```text
test/
├── core/formatters/
├── features/responsavel/domain/
├── features/responsavel/data/
├── features/responsavel/presentation/providers/
└── features/responsavel/presentation/pages/
```

**Structure Decision**: single Flutter app com uma feature vertical (`responsavel`) e widgets compartilhados em `core/ui`. Sem `package:` extra; sem backend local.

## Implementation Phases

### Fase 0 — Banco e setup (gate)

1. Aprovar e aplicar a **migração aditiva** (`contracts/supabase-rpc.md` §9): colunas de perfil, `meta_saldo`/`limite_saldo_baixo`, `emoji`, correção de `fn_is_responsavel_do_aluno`, RPCs novas/estendidas.
2. Aprovar e aplicar a **migração de RLS** (§10) — remover `"Leitura autenticada *"` e adicionar policies por vínculo; `REVOKE ... FROM anon`.
3. `flutter pub get`; adicionar deps; `dart run build_runner build --delete-conflicting-outputs`.
4. `.gitignore`: `.env` (e `.widget_preview/`, `build/` já cobertos).
5. Assets: logo do Figma (`31:1540`) em `assets/images/`, fonte Inter em `assets/fonts/` + `pubspec.yaml`.
6. Smoke test das RPCs via MCP com um usuário autenticado de teste (queries read-only; sem imprimir PII).

**Critério de saída**: RPCs retornam dados escopados; nenhuma policy `USING (true)` em tabela sensível; `flutter analyze` sem novos problemas.

### Fase 1 — Fundação de UI

- Tema (`ColorScheme`, tipografia, spacing, shapes, `ThemeExtension`).
- `core/ui/models` + widgets genéricos + testes de widget/preview.
- `Failure`, formatadores BRL/data + testes.

**Critério de saída**: widgets renderizam nos estados normal/vazio/erro/loading; testes verdes.

### Fase 2 — Domain

- Entidades, `Money`, `StatusDependente`, `HistoricoFiltros`, `ResumoConsumo`, interface de repositório.
- Cálculo de resumo e produto favorito + testes unitários.
- Validações de formulário (telefone/CEP/UF) + testes.

**Critério de saída**: `dart test` (via `flutter test`) verde para domain; zero import de Flutter/Supabase.

### Fase 3 — Data

- DTOs `freezed`/`json_serializable`, mappers, `SupabaseResponsavelDataSource` (RPCs), repositório, fake para testes.
- Testes de parsing com fixtures e de mapeamento de erro.

**Critério de saída**: repositório fake e Supabase compartilham o mesmo contrato; fixtures cobrem payloads reais.

### Fase 4 — Providers, mutations e navegação

- Providers `@riverpod`, `filhoSelecionadoProvider`, `historicoFiltrosProvider`.
- Mutations `Mutation<T>` nativas + invalidação.
- `go_router` + shell + `SessionGate`.
- Testes de providers com overrides.

**Critério de saída**: trocar filho/filtro recomputa sem recarregar; mutations expõem pending/success/error.

### Fase 5 — Páginas

- Home, Dados cadastrais, Histórico compostas pelos widgets.
- Estados de loading/vazio/erro; semântica; escala 200%.
- Widget tests por página e por estado.

**Critério de saída**: cenários da spec cobertos; navegação preserva estado.

### Fase 6 — Verificação final

```sh
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter build web
```

- Comparar `flutter analyze` com baseline de 10 `deprecated_member_use`.
- Rodar `quickstart.md` de ponta a ponta.
- Atualizar `AGENTS.md` em commit separado (deps, comandos, estrutura).

## Complexity Tracking

| Decisão | Por que | Alternativa rejeitada |
|---|---|---|
| RPCs `SECURITY DEFINER` | Isolamento por vínculo sem expor `SELECT` amplo; corrige RLS permissivo | PostgREST direto exigiria policies amplas e mais superfície de erro |
| Mutations nativas do Riverpod 3.5 | `riverpod_mutations_generator` é irresolvível com `riverpod_generator 4.x` + `flutter_test`; a API nativa cobre o mesmo contrato sem dependência extra | `riverpod_mutations_annotation` + glue manual (API `@internal`, sem ganho) |
| Agregação no app | Uma fonte de verdade para lista e resumo; filtro por produto coerente | Agregar no banco em paralelo à lista (risco de divergência) |
| `StatefulShellRoute.indexedStack` | Preserva estado das abas (SC-010) | `Navigator` simples perderia estado |

## Riscos e mitigações

| Risco | Impacto | Mitigação |
|---|---|---|
| Remoção de RLS permissivo afetar PDV | Alto | Aplicar só após aprovação; testar staff/PDV; rollback documentado |
| Mutations: pacote `riverpod_mutations` incompatível com o toolchain | Médio | Resolvido: API nativa do Riverpod 3.5 (ver `research.md` D3) |
| Sem histórico de migrations | Médio | Primeira migração via `apply_migration`; revisar SQL; sem DDL destrutivo |
| Sem sessão no app (login fora de escopo) | Médio | `SessionGate` + sessão persistida; demo com login manual documentado |
| Múltiplas unidades por aluno | Baixo | Agregação de saldo + unidade mais antiga; documentado |
| Sem emoji em produtos antigos | Baixo | Fallback de ícone/inicial |

## Next Step

`/speckit.tasks` para quebrar as fases em tarefas executáveis, após aprovação das migrações da Fase 0.

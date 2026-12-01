# Cantina Fácil — Constitution

**Version**: 1.0.0
**Ratified**: 2026-11-30
**Last Amended**: 2026-11-30

## Core Principles

### I. Clean Architecture por feature (NON-NEGOTIABLE)

Cada feature vive em `lib/features/<feature>/{domain,data,presentation}`. O `domain` é Dart puro: entidades, value objects, enums e contratos de repositório; é proibido importar Flutter, Riverpod ou Supabase. O `data` implementa os contratos (Supabase, DTOs, mappers). A `presentation` depende de `domain` e de providers; nunca acessa Supabase, HTTP ou DTOs. Dependências apontam para dentro: `presentation → domain ← data`. Se uma tela importa `supabase_flutter`, o código está errado.

### II. Riverpod 3 + codegen (NON-NEGOTIABLE)

Todo provider usa `@riverpod` e geração via `build_runner` (`part` + `.g.dart`). Providers são granulares, `autoDispose` por padrão e expõem `AsyncValue` para dados remotos. Telas são `ConsumerWidget` ou `ConsumerStatefulWidget`; `setState` só para estado efêmero de animação/controller, nunca para dados de domínio. É proibido `Provider`/`ChangeNotifier`/`StateNotifier` manuais e proibido `ref.watch` dentro de widgets puramente visuais.

### III. Mutations com riverpod_mutations (NON-NEGOTIABLE)

Efeitos colaterais usam `@mutation` (`riverpod_mutations_annotation`) em métodos de `Notifier` ou funções top-level. A UI observa o par `(MutationState<T>, F)` via `@mutationPair` e reage a idle/pending/error/success. Providers continuam com `@riverpod`/codegen. É proibido `isLoading`/`error` manual no estado do provider para submits. Filtros e seleção síncronos usam `Notifier`, não mutation. Todo uso de mutation fica isolado em `presentation/mutations` para permitir troca futura sem tocar nas telas.

### IV. Widgets desacoplados (NON-NEGOTIABLE)

Proibido `Widget _buildAlgo()` e widgets privados que só existem dentro de uma página. Todo bloco visual é uma classe `Widget`/`StatelessWidget` nomeada, em `core/ui` (genérica) ou `features/<f>/presentation/widgets` (composição). Widgets visuais recebem view models imutáveis e callbacks; não recebem `WidgetRef` nem leem providers, exceto páginas e conectores nomeados (`*_consumer.dart`). View models não importam DTOs.

### V. Material Design 3 como base

Antes de criar componente, usar o equivalente Material (`Card`, `ListTile`, `NavigationBar`, `FilledButton`, `OutlinedButton`, `TextButton`, `TextFormField`, `Chip`, `LinearProgressIndicator`, `CircleAvatar`, `SnackBar`, `showDatePicker`, `DropdownButtonFormField`). Componente custom só quando não houver equivalente (ex.: chip com ponto de status, cartão de compra). Figma é referência visual, não catálogo de componentes a duplicar.

### VI. Tema light-only e tokens centralizados

Tema claro único em `app/theme`, derivado dos frames: cores, tipografia Inter, raios 10/16/100, espaçamento 4–32, elevação 0 com bordas. Proibido `Color(0x...)`, `TextStyle` ou `EdgeInsets` mágicos em widgets; usar `Theme.of(context)`, `AppSpacing` e o `ThemeExtension` semântico. Dark mode fora de escopo até nova emenda.

### VII. Supabase como backend único

Acesso remoto apenas via data sources/repositories na camada `data`. Credenciais via `--dart-define` (`SUPABASE_URL`, `SUPABASE_ANON_KEY`), nunca versionadas nem logadas. Consultas sempre escopadas pelo usuário autenticado e dependentes de RLS. Dados pessoais não aparecem em logs, erros exibidos ou analytics.

### VIII. Verificação antes de concluir

Toda tarefa termina com: `dart run build_runner build --delete-conflicting-outputs`, `flutter analyze` (sem novos problemas além do baseline de 10 `deprecated_member_use`) e `flutter test` verde. `domain` e agregações têm testes unitários; widgets reutilizáveis e estados de tela têm widget tests com `ProviderScope` e overrides. Proibido declarar conclusão sem a saída dos comandos.

### IX. pt-BR, acessibilidade e formatação

Textos em português do Brasil. Moeda com `intl` (pt_BR, R$), datas `dd/MM/yy` e `dd/MM/yy 'às' HH:mm`. Ícones decorativos com `excludeFromSemantics`; botões e listas com rótulos semânticos; contraste mínimo AA; alvos ≥48dp; layout sem overflow com escala de texto 200%.

### X. Escopo incremental (YAGNI)

Nesta feature: sem login, sem recarga, sem exportação PDF, sem criação de compras. Contratos podem prever extensão, mas nenhum código especulativo. Complexidade só entra com requisito e teste.

## Governance

Esta constitution prevalece sobre preferências locais. Emendas via `/speckit.constitution`, com justificativa e atualização dos templates. Todo plano declara como cumpre os princípios I–IV; violação bloqueia o merge.

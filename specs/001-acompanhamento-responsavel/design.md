# Design — Feature 001: Acompanhamento do Responsável

**Feature**: `001-acompanhamento-responsavel`
**Figma**: arquivo `Ix81tPpRazu3OGSM1YWshZ` (`PI5 - Cantina Facil`)
**Largura de referência**: 390 · **Tema**: claro

## 1. Frames

| Tela | Node | Tamanho | Blocos |
|---|---|---|---|
| Home do responsável | `31:1534` | 390×1303 | marca/logout, saudação, card do responsável, seletor de filhos, card do filho selecionado (saldo + meta + status), alerta de saldo baixo, compras recentes, ajuda, bottom nav |
| Dados cadastrais | `31:1390` | 390×1739 | marca/logout, voltar + título, card responsável (editar), card endereço (editar), dependentes (editar), solicitar recarga, ajuda, bottom nav |
| Histórico de compras | `31:871` | 390×2470 | marca/logout, título, seletor de filhos (Todos/Lucas/Sofia), resumo (total gasto, compras, favorito), painel de filtros (período, produto), lista detalhada, ajuda, bottom nav |

Conteúdo de referência: "Olá, Maria Silva!", "Lucas Silva · E.M. Girassol · 3º ano", "R$ 28,50", "Meta: R$ 50,00", "14 compras", "Cupcake Menta", "Cookie Misto", "Donut Coral", "Filtrar consumo", "Exportar PDF".

> "Exportar PDF" aparece no frame, mas **está fora de escopo** — não implementar.

## 2. Tokens de cor

| Papel Material 3 | Hex | Uso |
|---|---|---|
| primary | `#63191C` | CTA, valores, item ativo |
| onPrimary | `#FFFFFF` | texto sobre primary |
| scaffoldBackground | `#F3E8D5` | fundo |
| surface | `#FFFCF6` | cards, bottom nav |
| surfaceContainer | `#F6EFE3` | campos/boxes de valor |
| surfaceContainerHigh | `#F5E5D6` | realce suave |
| outline | `#DFD1BB` | bordas |
| onSurface | `#351719` | títulos |
| onSurfaceVariant | `#594039` | texto secundário |
| body (onSurfaceVariant/body) | `#422924` | corpo |
| error | `#832C22` | saldo baixo/alerta |
| errorContainer | `#F2DEDA` | fundo de alerta |
| success (ThemeExtension) | `#376B50` | status "Ativo" |
| successContainer (ThemeExtension) | `#E8EFE4` | fundo do status |
| tertiary / accent | `#B4863B` | progresso |
| progressTrack (ThemeExtension) | `#EBD9B7` | trilho da barra |

Unificar com a paleta existente em `lib/app/src/core/ui/vendas/venda_cores.dart` (quase idêntica: `#F3E8D4`, `#FFFCF7`, `#E1D1B8`, `#741B20`). Nenhuma cor hardcoded fora do tema.

## 3. Tipografia (Inter)

Pesos: Regular 400, SemiBold 600, Bold 700, ExtraBold 800.

| Estilo | Tam./Altura | Peso | Uso |
|---|---|---|---|
| displaySmall | 34 / 40, ls −1.0 | 700 | saldo |
| headlineMedium | 26 / 32, ls −0.8 | 700 | saudação |
| titleLarge | 20 / 26, ls −0.5 | 700 | título de seção |
| titleMedium | 16 / 22 | 700 | título de card |
| bodyLarge | 14 / 20 | 400 | corpo |
| bodyMedium | 13 / 18 | 400 | secundário |
| bodySmall | 12 / 16 | 400 | legendas |
| labelLarge | 14 / 20 | 600 | botões |
| labelMedium | 12 / 16 | 600 | chips/links |
| labelSmall | 11 / 14 | 600 | status/overline |

## 4. Formas e espaçamento

- Raios: `10` (botões, ícones, thumb), `16` (cards, inputs, topo do bottom nav), `100` (chips/pills).
- Elevação 0; profundidade por borda.
- Margem lateral 20; gap de seção 24; padding de card 16; gap interno 12–14.

## 5. Mapeamento Figma → Material 3

| Figma | Material 3 |
|---|---|
| bottom nav | `NavigationBar` + tema |
| cards | `Card` (elevation 0, borda, raio 16) |
| botões | `FilledButton` / `OutlinedButton` / `TextButton` |
| campos | `TextFormField` + `InputDecoration` |
| filtro de período | `showDatePicker` com locale `pt_BR` (`showDateRangePicker` se período) |
| filtro de produto | `DropdownButtonFormField` |
| saldo/meta | `LinearProgressIndicator` (5px, raio 100) |
| avatar | `CircleAvatar` (monograma) |
| status | custom só pelo ponto (não existe no Material) |
| produto | emoji em container 42×42 (Figma já usa emoji) |
| marca | asset PNG exportado do Figma (node `31:1540`) |

Ícones Material: `home`, `person`, `receipt_long`, `logout`, `info_outline`, `phone`, `chat`, `warning_amber`, `calendar_today`, `search`, `edit`, `arrow_back`, `users`, `account_balance_wallet`, `favorite`, `schedule`. (Figma usa Lucide; diferença de desenho é aceita por Material-first.)

## 6. Inventário de widgets reutilizáveis (`core/ui`)

Todos recebem view models imutáveis + callbacks; nenhum recebe `WidgetRef`.

| Widget | Responsabilidade |
|---|---|
| `AppBrandHeader` | logo + nome da marca + ação de sair |
| `AppCard` | container padrão (borda, raio 16, padding 16) |
| `AppSectionHeader` | título de seção + ação opcional (editar, ver tudo) |
| `AppStatusChip` | pill de status com ponto colorido + texto |
| `AppChildSelector` | lista horizontal de filhos selecionáveis com saldo |
| `AppBalanceProgress` | saldo, meta e barra de progresso |
| `AppPurchaseCard` | item de compra (produto, aluno, data, quantidade, valor) |
| `AppPurchaseList` | lista de compras com estados loading/vazio/erro |
| `AppReadOnlyField` | rótulo + valor para dados cadastrais |
| `AppEditableSectionHeader` | cabeçalho de seção com botão editar |
| `AppFilterPanel` | filtros de período e produto |
| `AppEmptyState` / `AppErrorState` / `AppLoadingState` | estados de tela |
| `AppHelpLink` | link "Precisa de ajuda? Fale com o admin" |
| `AppBottomNav` | `NavigationBar` com 3 abas |

Composições específicas em `features/responsavel/presentation/widgets/` (ex.: seletor de responsável, resumo de consumo, alerta de saldo baixo).

## 7. View models (sem Flutter/Supabase)

`ChildSelectorItem`, `ChildCardData`, `ResponsavelSummaryData`, `PurchaseCardData`, `StatusBadgeData`, `ReadOnlyFieldData`, `FilterOption`, `ConsumoResumoData`, `DadosCadastraisData`.

## 8. Estados

Cada tela e cada lista têm: **loading**, **vazio** e **erro** com ação de tentar de novo. Edições têm estados **pendente**, **sucesso** e **erro** sem bloquear a tela inteira.

## 9. Acessibilidade

- Ícones decorativos com `excludeFromSemantics`.
- Botões com rótulo semântico; lista de compras com descrição por item.
- Contraste mínimo AA; alvos ≥48dp.
- Suporte a escala de texto até 200% sem overflow.
- "Saldo baixo" nunca só por cor.

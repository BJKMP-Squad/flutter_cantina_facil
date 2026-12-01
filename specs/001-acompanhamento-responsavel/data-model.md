# Data Model — Acompanhamento do Responsável

**Feature**: `001-acompanhamento-responsavel`
**Fonte de verdade do banco**: `schema.md`

## 1. Entidades de domínio

### `Responsavel`

| Campo | Tipo | Regra |
|---|---|---|
| `id` | `String` | igual a `auth.users.id`; somente leitura |
| `nome` | `String` | não vazio, editável |
| `email` | `String?` | somente leitura |
| `cpf` | `String?` | somente leitura, mascarado na UI |
| `celular` | `String?` | editável; telefone principal |
| `contatoAlternativoNome` | `String?` | editável |
| `contatoAlternativoCelular` | `String?` | editável |
| `clienteDesde` | `DateTime?` | `cantina_profiles.criado_em`; somente leitura |
| `endereco` | `Endereco?` | editável |

### `Endereco`

| Campo | Tipo | Regra |
|---|---|---|
| `logradouro` | `String?` | `endereco` |
| `numero` | `String?` | `num_end` |
| `bairro` | `String?` | |
| `cep` | `String?` | validar 8 dígitos quando informado |
| `cidade` | `String?` | |
| `estado` | `String?` | UF com 2 letras quando informado |
| `complemento` | `String?` | ausente → "Não informado" na UI |

### `Dependente` (aluno)

| Campo | Tipo | Regra |
|---|---|---|
| `id` | `String` | `aluno.id_aluno` |
| `nome` | `String` | `nome_completo_aluno`; editável |
| `instituicao` | `String` | `unidade.nome`; somente leitura |
| `anoTurma` | `String` | `aluno.serie`; editável |
| `ativo` | `bool` | `aluno.ativo`; somente leitura |
| `saldo` | `Money` | `carteira.saldo` agregado |
| `meta` | `Money` | `carteira.meta_saldo` |
| `limiteSaldoBaixo` | `Money` | `carteira.limite_saldo_baixo` |

**Status derivado**: `saldoBaixo = saldo < limiteSaldoBaixo`; `status = saldoBaixo ? saldoBaixo : (ativo ? ativo : inativo)`.

### `Compra`

| Campo | Tipo | Regra |
|---|---|---|
| `id` | `String` | `venda.id_venda` |
| `dataHora` | `DateTime` | `venda.criado_em` (UTC → local) |
| `alunoId` | `String` | `venda.id_aluno` |
| `alunoNome` | `String` | join `aluno` |
| `instituicao` | `String` | `unidade.nome` |
| `total` | `Money` | `venda.total` |
| `itens` | `List<ItemCompra>` | `itens_venda` |

### `ItemCompra`

| Campo | Tipo | Regra |
|---|---|---|
| `produtoNome` | `String` | `produto.nome` |
| `emoji` | `String?` | `produto.emoji` |
| `quantidade` | `int` | `quantidade` (numeric inteiro) |
| `precoUnitario` | `Money` | `preco_unitario` |
| `total` | `Money` | `total_itens` |

> A RPC de histórico não devolve `id_produto` nos itens; a identidade do produto
> na UI é o nome. `produtoId` não faz parte da entidade.

### `ResumoConsumo`

| Campo | Tipo | Regra |
|---|---|---|
| `totalGasto` | `Money` | soma de `Compra.total` |
| `quantidadeCompras` | `int` | quantidade de compras |
| `produtoFavorito` | `String?` | produto com maior quantidade somada; empate → maior valor; sem itens → `null` |
| `contagemExibida` | `String` | ex.: "14 compras" |

## 2. Value objects

### `Money`

- Interno: `int centavos`.
- `Money.fromReais(num)`, `Money.parse(String)`, `Money.zero`.
- Operações: `+`, `-`, `* int`, `comparTo`, `isNegative`.
- Formatação: `formatBrl()` → `R$ 1.234,56` via `intl`, locale `pt_BR`.
- Nunca usar `double` para dinheiro após o parsing.

### `StatusDependente`

```text
enum StatusDependente { ativo, saldoBaixo, inativo }
```

Regras:
- `inativo` quando `!ativo`.
- `saldoBaixo` quando `ativo && saldo < limite`.
- `ativo` caso contrário.
- UI sempre mostra rótulo textual + marcador visual.

### `HistoricoFiltros`

| Campo | Tipo | Default |
|---|---|---|
| `alunoId` | `String?` | `null` = todos |
| `dataInicio` | `DateTime?` | `null` |
| `dataFim` | `DateTime?` | `null` |
| `produtoId` | `String?` | `null` |

Invariantes: `dataInicio <= dataFim`; ambas nulas ou ambas preenchidas; período máximo não limitado nesta entrega.

## 3. DTOs (data layer)

| DTO | Origem | Campos |
|---|---|---|
| `ResponsavelDto` | `cantina_profiles` / RPC perfil | id, nome, email, cpf, celular, contatos, endereço, criado_em |
| `DependenteDto` | `fn_listar_meus_dependentes` | id_aluno, nome_aluno, unidade, serie, ativo, saldo, meta_saldo, limite_saldo_baixo |
| `CompraDto` | `fn_historico_gastos_aluno` | id_venda, data, id_aluno, nome_aluno, unidade, total, itens[] |
| `ItemCompraDto` | idem | produto, emoji, quantidade, preco_unitario, total |
| `ResumoDto` | idem (campos agregados) | total_gasto, quantidade_compras (usados como validação cruzada) |

Todos com `freezed` + `json_serializable`, `@JsonSerializable(fieldRename: FieldRename.snake)` e `explicitToJson`.

## 4. Mapeamento RPC → domínio

| RPC | Retorno | Uso |
|---|---|---|
| `fn_listar_meus_dependentes()` | setof dependente | Home (lista + saldo) e seletor do histórico |
| `fn_consultar_dados_dependente(p_id_aluno)` | linha de dependente | detalhe/validação de vínculo |
| `fn_historico_gastos_aluno(p_id_aluno, p_data_inicio, p_data_fim, p_id_produto, p_limite)` | jsonb | Histórico e compras recentes |
| `fn_atualizar_meu_perfil(...)` | perfil atualizado | mutation de perfil |
| `fn_atualizar_dependente(p_id_aluno, p_nome_completo, p_serie)` | dependente atualizado | mutation de dependente |

## 5. Providers e mutations

### Providers (`@riverpod`)

| Provider | Tipo | Depende de |
|---|---|---|
| `supabaseClientProvider` | `SupabaseClient` | — |
| `responsavelRepositoryProvider` | `ResponsavelRepository` | client |
| `dependentesProvider` | `AsyncValue<List<Dependente>>` | repository |
| `filhoSelecionadoProvider` | `Notifier<String?>` | `dependentesProvider` |
| `dadosCadastraisProvider` | `AsyncValue<DadosCadastrais>` | repository + dependentes |
| `historicoFiltrosProvider` | `Notifier<HistoricoFiltros>` | — |
| `produtosDisponiveisProvider` | `AsyncValue<List<ProdutoOpcao>>` | histórico/dependentes |
| `historicoProvider` | `AsyncValue<HistoricoConsumo>` | filtros + repository |
| `comprasRecentesProvider` | `AsyncValue<List<Compra>>` | filho selecionado + repository |

### Mutations (`Mutation<T>` nativa do Riverpod 3.5)

| Mutation | Efeito | Invalida |
|---|---|---|
| `salvarPerfilMutation` | `fn_atualizar_meu_perfil` | `dadosCadastraisProvider` |
| `salvarDependenteMutation` | `fn_atualizar_dependente` | `dadosCadastraisProvider`, `dependentesProvider` |
| `sairMutation` | `auth.signOut()` | sessão |

Estados observados: `MutationIdle`, `MutationPending`, `MutationError`, `MutationSuccess`. Cada mutation vive em `presentation/mutations/` como `Mutation<T>`; a UI faz `ref.watch(mutation)` e dispara com `mutation.run(ref, (tsx) async { ... })`. Não há `isLoading` manual.

## 6. Regras de validação

| Campo | Regra | Mensagem |
|---|---|---|
| `nome` | 2–120 caracteres | "Informe o nome." |
| `celular` / contato | 10–11 dígitos quando informado | "Telefone inválido." |
| `cep` | 8 dígitos quando informado | "CEP inválido." |
| `estado` | 2 letras quando informado | "UF inválida." |
| `nome_completo_aluno` | 2–120 caracteres | "Informe o nome do dependente." |
| `serie` | não vazio, ≤ 60 caracteres | "Informe o ano/turma." |
| período | início ≤ fim | "Período inválido." |

Normalização: telefone/CEP armazenados apenas com dígitos; exibição formatada (`(11) 91234-5678`, `12345-678`).

## 7. Transições de estado

```text
Tela: idle → loading → (data | empty | error) → retry → loading
Mutation: idle → pending → (success | error) → idle
```

- `success`: invalida provider dependente e fecha o modo de edição.
- `error`: mantém os valores digitados, mostra mensagem e permite tentar novamente.
- `loading` nunca substitui a tela inteira durante um submit; apenas o botão/section fica pendente.

## 8. Premissas de dados

- Um aluno pode ter mais de uma `carteira` (por unidade). A Home soma os saldos e exibe a unidade ativa mais antiga.
- Somente `venda.status = 'paid'` entra no histórico; `pending`, `void` e `refunded` ficam fora.
- `itens_venda.quantidade` é `numeric`, mas o domínio usa `int` (valores inteiros na cantina); valores fracionários são truncados no mapeamento e registrados em teste.
- `meta_saldo` e `limite_saldo_baixo` vêm de `carteira`; defaults 50,00 e 10,00.
- O emoji do produto é opcional; ausência não quebra a UI.

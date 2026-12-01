# Contrato — RPCs Supabase

**Feature**: `001-acompanhamento-responsavel`
**Status**: proposta de migração (Fase 0), requer aprovação antes de aplicar
**Base**: schema real em `../schema.md`

## Convenções

- Todas as funções são `SECURITY DEFINER` com `SET search_path = ''` e nomes totalmente qualificados (`public.*`).
- Todas validam `auth.uid()`; sem sessão → erro `P0001` com mensagem `not_authenticated`.
- Autorização por vínculo (`public.fn_is_responsavel_do_aluno`) ou pelo próprio `auth.uid()`.
- `EXECUTE` revogado de `anon`; concedido a `authenticated`.
- Datas de entrada são `date` no fuso local; instantes de saída são `timestamptz` (UTC).
- Valores monetários são `numeric`, serializados como número JSON; o app converte para centavos.

## 1. `fn_is_responsavel_do_aluno(p_aluno_id uuid) → boolean`

Correção da função existente:

```sql
--usa responsavel_aluno.id_usuario_responsavel (coluna real)
select exists (
  select 1 from public.responsavel_aluno ra
  where ra.id_aluno = p_aluno_id
    and ra.id_usuario_responsavel = auth.uid()
);
```

## 2. `fn_obter_meu_perfil() → table(...)`

Retorna o perfil do usuário autenticado.

| Coluna | Tipo | Origem |
|---|---|---|
| `id` | uuid | `cantina_profiles.id` |
| `nome` | text | `nome` |
| `email` | text | `email` |
| `cpf` | text | `cpf` |
| `celular` | text | `celular` (nova) |
| `nome_contato_alternativo` | text | nova |
| `celular_contato_alternativo` | text | nova |
| `endereco` | text | nova |
| `num_end` | text | nova |
| `bairro` | text | nova |
| `cep` | text | nova |
| `cidade` | text | nova |
| `estado` | text | nova |
| `complemento` | text | nova |
| `criado_em` | timestamptz | `criado_em` |

Erros: `not_authenticated`, `profile_not_found`.

## 3. `fn_listar_meus_dependentes() → table(...)`

Uma linha por dependente ativo do responsável autenticado.

| Coluna | Tipo | Regra |
|---|---|---|
| `id_aluno` | uuid | |
| `nome_aluno` | text | `aluno.nome_completo_aluno` |
| `unidade` | text | `unidade.nome` da unidade ativa mais antiga |
| `serie` | text | `aluno.serie` |
| `ativo` | bool | `aluno.ativo` |
| `saldo` | numeric | `sum(carteira.saldo)` das unidades ativas |
| `meta_saldo` | numeric | `max(carteira.meta_saldo)`; default 50.00 |
| `limite_saldo_baixo` | numeric | `max(carteira.limite_saldo_baixo)`; default 10.00 |

Regras:
- `JOIN responsavel_aluno ra ON ra.id_aluno = a.id_aluno AND ra.id_usuario_responsavel = auth.uid()`.
- `JOIN aluno_unidade au ... AND au.ativo = true`.
- Sem dependentes → conjunto vazio (não é erro).
- Um aluno com múltiplas unidades → uma linha agregada (premissa documentada).

## 4. `fn_consultar_dados_dependente(p_id_aluno uuid) → table(...)`

Mesmas colunas de `fn_listar_meus_dependentes`, porém para um único aluno. Erros: `not_authenticated`, `not_authorized`, `dependent_not_found`.

## 5. `fn_listar_produtos_dos_dependentes() → table(id_produto uuid, nome text, emoji text)`

Produtos distintos já comprados pelos dependentes do responsável (para o filtro). Ordenado por `nome`. Sem dependentes/compras → vazio.

## 6. `fn_historico_gastos_aluno(...) → jsonb`

```sql
fn_historico_gastos_aluno(
  p_id_aluno uuid,
  p_data_inicio date default null,
  p_data_fim date default null,
  p_id_produto uuid default null,
  p_limite int default null
) returns jsonb
```

Resposta:

```json
{
  "total_gasto": 28.50,
  "quantidade_compras": 3,
  "compras": [
    {
      "id_venda": "uuid",
      "data": "2026-11-28T14:32:00+00:00",
      "id_aluno": "uuid",
      "nome_aluno": "Lucas Silva",
      "unidade": "E.M. Girassol",
      "total": 12.50,
      "itens": [
        { "produto": "Cookie Misto", "emoji": "🍪", "quantidade": 1, "preco_unitario": 4.50, "total": 4.50 }
      ]
    }
  ]
}
```

Regras:
- Somente `venda.status = 'paid'`.
- Escopo: `venda.id_aluno` vinculado a `auth.uid()` em `responsavel_aluno`.
- `p_data_inicio`/`p_data_fim` inclusivos no fuso local (`criado_em >= inicio::timestamp` e `< (fim + 1)::timestamp`).
- `p_id_produto` não nulo: inclui apenas compras com o produto e retorna apenas os itens desse produto; `total` da compra e `total_gasto` refletem a soma dos itens filtrados.
- `p_limite` aplica `limit` às compras, após ordenação `criado_em desc`.
- Ordenação: `criado_em desc`.
- Erros: `not_authenticated`, `not_authorized`.

## 7. `fn_atualizar_meu_perfil(...) → table(...)`

```sql
fn_atualizar_meu_perfil(
  p_nome text,
  p_celular text,
  p_nome_contato_alternativo text,
  p_celular_contato_alternativo text,
  p_endereco text,
  p_num_end text,
  p_bairro text,
  p_cep text,
  p_cidade text,
  p_estado text,
  p_complemento text
) returns table(...mesmas colunas de fn_obter_meu_perfil)
```

Regras:
- Atualiza somente `cantina_profiles` do `auth.uid()`.
- Sanitiza telefone/CEP para dígitos.
- `email`, `cpf`, `role`, `criado_em` imutáveis (não são parâmetros).
- Validações: `nome` 2–120; telefones 10–11 dígitos ou nulo; CEP 8 dígitos ou nulo; `estado` 2 letras ou nulo.
- Erros: `not_authenticated`, `invalid_nome`, `invalid_celular`, `invalid_cep`, `invalid_estado`.

## 8. `fn_atualizar_dependente(...) → table(...)`

```sql
fn_atualizar_dependente(
  p_id_aluno uuid,
  p_nome_completo text,
  p_serie text
) returns table(...mesmas colunas de fn_listar_meus_dependentes)
```

Regras:
- Exige `fn_is_responsavel_do_aluno(p_id_aluno)`; caso contrário `not_authorized`.
- Atualiza apenas `nome_completo_aluno` e `serie`.
- `ativo`, `id_org`, vínculo de unidade e carteira são imutáveis por esta RPC.
- Validações: nome 2–120; série 1–60.
- Erros: `not_authenticated`, `not_authorized`, `dependent_not_found`, `invalid_nome`, `invalid_serie`.

## 9. Migração de colunas

```sql
alter table public.cantina_profiles
  add column if not exists celular text,
  add column if not exists nome_contato_alternativo text,
  add column if not exists celular_contato_alternativo text,
  add column if not exists endereco text,
  add column if not exists num_end text,
  add column if not exists bairro text,
  add column if not exists cep text,
  add column if not exists cidade text,
  add column if not exists estado text,
  add column if not exists complemento text;

alter table public.carteira
  add column if not exists meta_saldo numeric(12,2) not null default 50.00,
  add column if not exists limite_saldo_baixo numeric(12,2) not null default 10.00;

alter table public.produto
  add column if not exists emoji text;
```

## 10. Endurecimento de RLS (após RPCs)

Remover policies `"Leitura autenticada *"` com `USING (true)` de:
`aluno`, `aluno_unidade`, `carteira`, `estoque`, `itens_venda`, `movimentacao_carteira`, `pagamento_venda`, `responsavel_aluno`, `venda`.

Manter:
- `cantina_profiles`: `SELECT` do próprio perfil (já existe).
- `produto`, `unidade`: leitura por `authenticated` (catálogo não pessoal) — avaliar escopo por organização em iteração futura.
- Policies "limpo" por unidade/org para staff.
- `transferencia_carteira`: já escopada.

Adicionar:
- `responsavel_aluno`: `SELECT` via `fn_can_access_aluno(id_aluno)` (já existe `resp_aluno_select_limpo`; passa a funcionar após a correção).
- `aluno`: `aluno_select_limpo` já usa `fn_can_access_aluno`; passa a funcionar.
- `aluno_unidade`, `carteira`, `venda`, `itens_venda`, `movimentacao_carteira`: `SELECT` por `fn_can_access_aluno(id_aluno)` para responsável, mantendo as policies por unidade para staff.

> Sem essa etapa, SC-008 não é atendido. A remoção das policies permissivas precisa de aprovação por poder afetar o PDV.

## 11. Códigos de erro

| Código | HTTP (PostgREST) | Significado |
|---|---|---|
| `P0001` | 400 | erro de negócio com mensagem (`not_authenticated`, `not_authorized`, `invalid_*`, `*_not_found`) |
| `42501` | 403 | sem permissão de execução/RLS |
| `PGRST202` | 404 | RPC não encontrada (migração não aplicada) |
| `57014` | 500 | timeout |

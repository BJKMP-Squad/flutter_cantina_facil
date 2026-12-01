# Schema real do Supabase — descoberta read-only

**Projeto**: `hlsbvsznkbscldncafwr`
**URL**: `https://hlsbvsznkbscldncafwr.supabase.co`
**Data da inspeção**: 2026-11-30
**Fonte**: Supabase MCP (`list_tables`, `list_migrations`, `execute_sql` read-only)
**Migrações registradas**: nenhuma (`list_migrations` vazio) — o schema foi criado fora do histórico de migrations.

> Este documento contém metadados de schema, não dados pessoais. Nenhum nome, e-mail, telefone ou CPF foi copiado.

## 1. Tabelas (schema `public`)

| Tabela | PK | Linhas | Observações |
|---|---|---|---|
| `organizacao` | `id_organizacao` | 1 | raiz multi-tenant |
| `unidade` | `id_unidade` | 2 | cantinas; FK composta `(id_unidade, id_org)` |
| `membros_organizacao` | `(id_org, id_usuario)` | 1 | papéis `owner`/`admin`; guarda endereço/contato do admin |
| `membro_unidade` | `(id_unid, id_usuario)` | 2 | papéis `manager`/`cashier`/`inventory` |
| `aluno` | `id_aluno` | 4 | `nome_completo_aluno`, `serie`, `ativo`, `id_org` |
| `aluno_unidade` | `(id_aluno, id_unid)` | 4 | vínculo aluno↔unidade com `id_org`, `ativo` |
| `responsavel_aluno` | `(id_aluno, id_usuario_responsavel)` | 2 | vínculo responsável↔aluno; `parentesco` |
| `carteira` | `id_carteira` | 4 | `saldo numeric >= 0` por `(id_aluno, id_unid)` |
| `transferencia_carteira` | `id` | 1 | transferência entre carteiras |
| `produto` | `id` | 4 | `nome`, `preco`, `ativo`, por unidade |
| `estoque` | `(id_unidade, id_produto)` | 4 | quantidade por unidade |
| `venda` | `id_venda` | 3 | `status` `pending`/`paid`/`void`/`refunded`, `total` |
| `itens_venda` | `id` | 5 | `quantidade`, `preco_unitario`, `total_itens` gerado |
| `pagamento_venda` | `id` | 3 | método `wallet`/`cash`/`card`/`other` |
| `movimentacao_carteira` | `id` | 5 | `tipo` `top_up`/`purchase`/`transfer_*`/`refund`/`adjustment` |
| `cantina_profiles` | `id` (FK `auth.users`) | 2 | `nome`, `email`, `cpf`, `role` (`responsavel`/`operador`/`gestor`) |

Distribuição atual: 1 `responsavel`, 1 `operador`, 1 `owner`, 1 `manager`, 1 `cashier`, 3 vendas `paid`, 2 vínculos responsável↔aluno.

## 2. Relacionamentos

```text
organizacao 1─N unidade 1─N produto 1─N itens_venda
organizacao 1─N aluno 1─N aluno_unidade N─1 unidade
aluno_unidade 1─1 carteira 1─N movimentacao_carteira
aluno 1─N responsavel_aluno N─1 auth.users
auth.users 1─1 cantina_profiles
venda N─1 unidade; venda N─1 aluno_unidade (id_aluno, id_unid)
venda 1─N itens_venda N─1 produto (id, id_unidade)
venda 1─N pagamento_venda N─1 carteira
```

## 3. Funções relevantes para a feature

| Função | Assinatura | Estado |
|---|---|---|
| `fn_is_responsavel_do_aluno(uuid)` | bool | **BUG**: procura colunas `id_usuario`/`user_id`, mas `responsavel_aluno` usa `id_usuario_responsavel` → sempre `false`. |
| `fn_can_access_aluno(uuid)` | bool | depende do bug acima; para responsável retorna `false`, para staff retorna por org/unidade. |
| `fn_can_access_unid(uuid)` | bool | apenas membros de org/unidade. |
| `fn_can_access_carteira(uuid)` | bool | unidade ou aluno (dependente do bug). |
| `fn_consultar_dados_dependente(uuid)` | table(nome_aluno, unidade, ano_turma, saldo, ativo) | `SECURITY INVOKER`, filtra `id_usuario_responsavel = auth.uid()`, mas depende de RLS permissivo. Sem meta/limite. |
| `fn_historico_gastos_aluno(uuid, date, date)` | jsonb | `SECURITY INVOKER`; retorna `total_gasto`, `quantidade_compras`, `compras[]` (`id_venda`, `data`, `unidade`, `total`, `itens[]`). Sem filtro por produto, sem `id_aluno`/`nome_aluno` por compra. |
| `fn_recarregar_carteira`, `fn_finalizar_venda`, `estornar_venda`, `registrar_venda`, `transferir_saldo_carteira` | — | fora de escopo desta feature. |
| `handle_new_cantina_user()` | trigger | cria `cantina_profiles` a partir de `raw_user_meta_data` (`nome`, `cpf`). |

Todas as funções estão com `EXECUTE` concedido a `anon` **e** `authenticated`.

## 4. RLS — achado crítico

Várias tabelas têm uma policy `"Leitura autenticada <tabela>"` com `USING (true)` para `authenticated`:

`aluno`, `aluno_unidade`, `carteira`, `estoque`, `itens_venda`, `movimentacao_carteira`, `pagamento_venda`, `produto`, `responsavel_aluno`, `unidade`, `venda`.

Policy permissiva é **OR** com as demais. Resultado: qualquer usuário autenticado lê **todas** as linhas, de todas as organizações. Isso viola a constitution (VII) e o critério SC-008 da spec ("responsável nunca vê dados de dependentes não vinculados").

Outros pontos:

- `cantina_profiles` só tem `SELECT` do próprio perfil; **não há policy de UPDATE**.
- `unidade`/`aluno_unidade`/`carteira`/`venda`/`itens_venda` têm policies "limpo" escopadas por `fn_can_access_unid`/`fn_can_access_aluno`, mas o responsável não passa nelas por causa do bug acima.
- `transferencia_carteira` é a única com policies de leitura/inserção realmente escopadas.

## 5. Lacunas entre schema e feature

| Necessidade da spec | Schema atual | Conclusão |
|---|---|---|
| Nome do responsável, "desde" | `cantina_profiles.nome`, `criado_em` | OK |
| Telefone principal | — | **faltam colunas** |
| Contato alternativo (nome/telefone) | só em `membros_organizacao` (admin da org) | **faltam colunas em `cantina_profiles`** |
| Endereço editável | só em `membros_organizacao` | **faltam colunas em `cantina_profiles`** |
| Editar dependente | `aluno.nome_completo_aluno`, `aluno.serie`, `aluno.ativo` | definir campos editáveis + RPC com checagem |
| Instituição | `unidade.nome` via `aluno_unidade` | OK |
| Ano/turma | `aluno.serie` (ex.: "6º Ano B") | OK — não há coluna `turma` separada |
| Saldo | `carteira.saldo` | OK |
| Meta | — | **falta coluna** |
| Limite de saldo baixo | — | **falta coluna** |
| Produto favorito | derivável de `itens_venda` | OK (cálculo no app) |
| Filtro por produto | `itens_venda.id_produto` | OK; RPC atual não suporta → estender/computar |
| Emoji do produto | — | **falta coluna** (fallback por ícone) |
| Histórico "Todos os filhos" | RPC por aluno | agregar no app ou estender RPC |
| Edição de perfil/dependente | sem policy de UPDATE | **RPC `SECURITY DEFINER`** |

## 6. Migração proposta (Fase 0 — requer aprovação)

Migração aditiva, sem `DROP TABLE`/`TRUNCATE`, aplicada via MCP (`apply_migration`):

1. **`cantina_profiles`**: adicionar `celular`, `nome_contato_alternativo`, `celular_contato_alternativo`, `endereco`, `num_end`, `bairro`, `cep`, `cidade`, `estado`, `complemento` (todos `text null`).
2. **`carteira`**: adicionar `meta_saldo numeric(12,2) not null default 50.00` e `limite_saldo_baixo numeric(12,2) not null default 10.00`.
3. **`produto`**: adicionar `emoji text null`.
4. **Corrigir `fn_is_responsavel_do_aluno`** para usar `id_usuario_responsavel` (com `security definer` e `search_path = ''`).
5. **Trocar a policy `resp_aluno_manage_limpo`** por `resp_aluno_manage_staff` (staff da org do aluno). Sem isso, a correção do vínculo daria ao responsável poder de INSERT/UPDATE/DELETE em `responsavel_aluno`. Vai na migração 001, junto da correção.
6. **Criar helper `fn_is_aluno_org_member(uuid)`** para policies sem recursão de RLS.
7. **Criar RPCs de leitura** `SECURITY DEFINER` com checagem `auth.uid()`:
   - `fn_listar_meus_dependentes()` → `id_aluno, nome_aluno, unidade, serie, ativo, saldo, meta_saldo, limite_saldo_baixo`.
   - `fn_consultar_dados_dependente(p_id_aluno)` → dados do dependente + carteira, com checagem de vínculo.
   - `fn_historico_gastos_aluno(p_id_aluno, p_data_inicio, p_data_fim, p_id_produto, p_limite)` → estende o JSON com `id_aluno`, `nome_aluno` e `emoji`, filtra por produto e limita compras. A assinatura antiga de 3 args é removida.
8. **Criar RPCs de escrita** `SECURITY DEFINER`:
   - `fn_atualizar_meu_perfil(...)` → atualiza apenas colunas editáveis do próprio `cantina_profiles`.
   - `fn_atualizar_dependente(p_id_aluno, p_nome_completo, p_serie)` → só se `fn_is_responsavel_do_aluno`.
9. **Endurecer RLS** (migração 002, aprovação separada):
   - Remover as policies `"Leitura autenticada *"` com `USING (true)` de `aluno`, `aluno_unidade`, `carteira`, `estoque`, `itens_venda`, `movimentacao_carteira`, `pagamento_venda`, `produto`, `responsavel_aluno`, `unidade`, `venda` e `membro_unidade`.
   - Substituir `produto_auth_limpo`/`estoque_auth_limpo` (ALL para qualquer autenticado) por policies de staff por unidade.
   - Como as RPCs são `SECURITY DEFINER`, o responsável não precisa de `SELECT` amplo nas tabelas sensíveis.
   - Manter as policies por unidade para staff.
   - `REVOKE EXECUTE ... FROM anon` nas RPCs do responsável (vai na 001).
10. **Seed opcional** (apenas ambiente de demo, com aprovação): emojis dos 4 produtos existentes.

> **Risco**: remover as policies permissivas pode afetar outros apps/fluxos (PDV) que hoje dependem de leitura ampla. A migração deve ser revisada e aprovada antes de aplicar. Não há histórico de migrations; esta será a primeira migração registrada.

## 7. Contrato de dados confirmado

- Compra exibida no histórico = `venda` com `status = 'paid'`, valores de `itens_venda`, produto via `(id_produto, id_unid)`.
- Saldo = `carteira.saldo` do par `(id_aluno, id_unid)` ativo.
- Responsável = `auth.users.id` ligado por `responsavel_aluno.id_usuario_responsavel`.
- Perfil = `cantina_profiles` (`id` = `auth.users.id`).
- Instituição = `unidade.nome`; ano/turma = `aluno.serie`.
- Um aluno pode ter mais de uma unidade ativa; nesta entrega a Home agrega o saldo e usa a unidade ativa mais antiga como referência, a menos que a migração defina outra regra.

## 8. Consultas de verificação usadas

Todas read-only: `pg_policies`, `information_schema.triggers`, `information_schema.columns`, `pg_proc`/`pg_get_functiondef`, `information_schema.views`, `information_schema.routine_privileges`, contagens agregadas por `role`/`funcao`/`status`.

# Migrações — Fase 0

Projeto: `hlsbvsznkbscldncafwr`

| Arquivo | Status | Registro |
|---|---|---|
| `001_fase0_perfil_e_rpcs.sql` | **aplicada** | `20261130185617` / `fase0_perfil_e_rpcs` |
| `002_rls_hardening.sql` | **aplicada** | `20261130190117` / `fase0_rls_hardening` |
| `rollback_002_rls.sql` | reserva | — |

## 001 — aplicada e verificada

Verificações executadas via MCP em 2026-11-30:

- Colunas criadas: 10 em `cantina_profiles`, 2 em `carteira`, 1 em `produto`.
- 9 funções do responsável existem, todas `SECURITY DEFINER`.
- `fn_is_responsavel_do_aluno` corrigida (`id_usuario_responsavel`).
- `resp_aluno_manage_limpo` substituída por `resp_aluno_manage_staff`.
- `anon` não tem `EXECUTE` nas funções do responsável.
- Smoke test com JWT simulado do responsável:
  - `fn_listar_meus_dependentes()` → 2 dependentes, 2 ativos.
  - `fn_consultar_dados_dependente(...)` → 1 linha para aluno vinculado.
  - `fn_historico_gastos_aluno(..., p_limite=5)` → 1 compra; `total_gasto` 13.50.
  - Filtro por produto → 1 compra.
  - `fn_obter_meu_perfil()` → OK.
  - JSON do histórico com chaves `compras`, `quantidade_compras`, `total_gasto`; compra com `id_aluno`, `nome_aluno`, `unidade`, `itens`; item com `emoji`.
  - `fn_atualizar_meu_perfil` e `fn_atualizar_dependente` → OK (teste em transação com rollback).
  - Aluno sem vínculo → `not_authorized`.
  - Responsável tentando inserir em `responsavel_aluno` → `42501` (RLS), buraco fechado.

## 002 — aplicada e verificada

Removeu as 12 policies `"Leitura autenticada *"` (`USING true`) e trocou
`produto_auth_limpo`/`estoque_auth_limpo` por `produto_staff_all`/`estoque_staff_all`
(`fn_can_access_unid`).

Dry-run em transação com rollback (2026-11-30) e verificação ao vivo após aplicar:

| Papel | Produtos | Estoque | Vendas | Carteiras | Alunos | Unidades |
|---|---|---|---|---|---|---|
| `manager` | 4 | 4 | 3 | 4 | 4 | 2 |
| `cashier` | 4 | 4 | 3 | 4 | 4 | 2 |
| responsável | 0 | — | 0 | — | 2 (só os próprios) | 0 |

- `select ... from pg_policies where qual = 'true'` → **nenhuma linha**.
- `produto_staff_all`, `estoque_staff_all`, `resp_aluno_manage_staff` presentes (`ALL`).
- Responsável continua com 2 dependentes via `fn_listar_meus_dependentes()`.

Rollback: `rollback_002_rls.sql` (com o aviso sobre a policy de
`responsavel_aluno`).

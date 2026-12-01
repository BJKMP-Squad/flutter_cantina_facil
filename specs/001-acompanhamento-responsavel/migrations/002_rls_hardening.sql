-- 002 — Fase 0: endurecimento de RLS
-- Projeto: hlsbvsznkbscldncafwr
-- Requer aprovação explícita: afeta qualquer cliente que dependa de leitura ampla
-- (ex.: PDV). As RPCs da migração 001 são SECURITY DEFINER e não dependem destas
-- policies para o responsável.
--
-- Antes de aplicar, guarde o SQL das policies removidas (ver rollback_002_rls.sql).

-- ============================================================
-- 1. Remove leitura ampla ("Leitura autenticada *" com USING true)
-- ============================================================

drop policy if exists "Leitura autenticada aluno" on public.aluno;
drop policy if exists "Leitura autenticada aluno_unidade" on public.aluno_unidade;
drop policy if exists "Leitura autenticada carteira" on public.carteira;
drop policy if exists "Leitura autenticada estoque" on public.estoque;
drop policy if exists "Leitura autenticada itens_venda" on public.itens_venda;
drop policy if exists "Leitura autenticada movimentacao_carteira" on public.movimentacao_carteira;
drop policy if exists "Leitura autenticada pagamento_venda" on public.pagamento_venda;
drop policy if exists "Leitura autenticada produto" on public.produto;
drop policy if exists "Leitura autenticada responsavel_aluno" on public.responsavel_aluno;
drop policy if exists "Leitura autenticada unidade" on public.unidade;
drop policy if exists "Leitura autenticada venda" on public.venda;
drop policy if exists "Leitura autenticada membro_unidade" on public.membro_unidade;

-- ============================================================
-- 2. Catálogo: qualquer autenticado podia INSERT/UPDATE/DELETE.
--    Passa a exigir vínculo com a unidade (staff).
-- ============================================================

drop policy if exists produto_auth_limpo on public.produto;
create policy produto_staff_all on public.produto
  for all
  to authenticated
  using (public.fn_can_access_unid(id_unidade))
  with check (public.fn_can_access_unid(id_unidade));

drop policy if exists estoque_auth_limpo on public.estoque;
create policy estoque_staff_all on public.estoque
  for all
  to authenticated
  using (public.fn_can_access_unid(id_unidade))
  with check (public.fn_can_access_unid(id_unidade));

-- ============================================================
-- 3. Conferência: nenhuma policy permissiva deve sobrar em tabela sensível
-- ============================================================
-- select tablename, policyname, cmd, qual
-- from pg_policies
-- where schemaname = 'public' and qual = 'true'
-- order by tablename, policyname;
--
-- Esperado após esta migração:
--   - nenhuma linha com qual = 'true' nas tabelas sensíveis;
--   - produto/estoque com produto_staff_all/estoque_staff_all (fn_can_access_unid);
--   - responsavel_aluno com resp_aluno_manage_staff (já criada na 001) + resp_aluno_select_limpo;
--   - demais tabelas com as policies *_select_limpo / *_manage_limpo já existentes.

notify pgrst, 'reload schema';

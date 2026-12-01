-- Rollback da migração 002 (RLS)
-- Use somente se o endurecimento causar regressão em outro cliente (ex.: PDV).
-- Reabre leitura ampla para qualquer usuário autenticado. Aplique com cautela.
--
-- ATENÇÃO: a recriação de resp_aluno_manage_limpo abaixo só é segura se a
-- migração 001 também for revertida (fn_is_responsavel_do_aluno corrigida).
-- Com a 001 ativa, essa policy permitiria ao responsável escrever vínculos do
-- próprio filho — não a recrie nesse caso.

drop policy if exists produto_staff_all on public.produto;
drop policy if exists estoque_staff_all on public.estoque;
drop policy if exists resp_aluno_manage_staff on public.responsavel_aluno;

create policy produto_auth_limpo on public.produto
  for all to authenticated
  using ((select auth.uid()) is not null)
  with check ((select auth.uid()) is not null);

create policy estoque_auth_limpo on public.estoque
  for all to authenticated
  using ((select auth.uid()) is not null)
  with check ((select auth.uid()) is not null);

create policy resp_aluno_manage_limpo on public.responsavel_aluno
  for all to authenticated
  using (public.fn_can_access_aluno(id_aluno))
  with check (public.fn_can_access_aluno(id_aluno));

create policy "Leitura autenticada aluno" on public.aluno
  for select to authenticated using (true);

create policy "Leitura autenticada aluno_unidade" on public.aluno_unidade
  for select to authenticated using (true);

create policy "Leitura autenticada carteira" on public.carteira
  for select to authenticated using (true);

create policy "Leitura autenticada estoque" on public.estoque
  for select to authenticated using (true);

create policy "Leitura autenticada itens_venda" on public.itens_venda
  for select to authenticated using (true);

create policy "Leitura autenticada movimentacao_carteira" on public.movimentacao_carteira
  for select to authenticated using (true);

create policy "Leitura autenticada pagamento_venda" on public.pagamento_venda
  for select to authenticated using (true);

create policy "Leitura autenticada produto" on public.produto
  for select to authenticated using (true);

create policy "Leitura autenticada responsavel_aluno" on public.responsavel_aluno
  for select to authenticated using (true);

create policy "Leitura autenticada unidade" on public.unidade
  for select to authenticated using (true);

create policy "Leitura autenticada venda" on public.venda
  for select to authenticated using (true);

create policy "Leitura autenticada membro_unidade" on public.membro_unidade
  for select to authenticated using (true);

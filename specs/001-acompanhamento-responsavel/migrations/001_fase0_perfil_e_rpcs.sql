-- 001 — Fase 0: colunas de perfil, meta/limite, correção de vínculo e RPCs do responsável
-- Projeto: hlsbvsznkbscldncafwr
-- Aplicar via Supabase MCP `apply_migration` (executa em transação).
-- NÃO é destrutiva: apenas ADD COLUMN, CREATE OR REPLACE e DROP das duas RPCs
-- antigas cuja assinatura/retorno muda (sem dependências registradas).

-- ============================================================
-- 1. Colunas aditivas
-- ============================================================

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

-- ============================================================
-- 2. Correção do vínculo responsável↔aluno
--    A função antiga consultava id_usuario/user_id; a coluna real é
--    id_usuario_responsavel, então sempre retornava false.
-- ============================================================

drop function if exists public.fn_is_responsavel_do_aluno(uuid);

create function public.fn_is_responsavel_do_aluno(p_aluno_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.responsavel_aluno ra
    where ra.id_aluno = p_aluno_id
      and ra.id_usuario_responsavel = (select auth.uid())
  );
$$;

-- Helper para policies: staff da organização do aluno (evita RLS recursiva em aluno).
create or replace function public.fn_is_aluno_org_member(p_aluno_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.aluno a
    where a.id_aluno = p_aluno_id
      and public.fn_is_org_member(a.id_org)
  );
$$;

-- 3b. Após a correção acima, a policy `resp_aluno_manage_limpo` (ALL com
--     fn_can_access_aluno) passaria a permitir que o responsável inserisse ou
--     removesse vínculos do próprio filho. Restringe escrita a staff da org.
--     A leitura escopada (resp_aluno_select_limpo) continua valendo.

drop policy if exists resp_aluno_manage_limpo on public.responsavel_aluno;
create policy resp_aluno_manage_staff on public.responsavel_aluno
  for all
  to authenticated
  using (public.fn_is_aluno_org_member(id_aluno))
  with check (public.fn_is_aluno_org_member(id_aluno));

-- ============================================================
-- 4. RPC — perfil do responsável
-- ============================================================

create or replace function public.fn_obter_meu_perfil()
returns table (
  id uuid,
  nome text,
  email text,
  cpf text,
  celular text,
  nome_contato_alternativo text,
  celular_contato_alternativo text,
  endereco text,
  num_end text,
  bairro text,
  cep text,
  cidade text,
  estado text,
  complemento text,
  criado_em timestamptz
)
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
begin
  if v_uid is null then
    raise exception 'not_authenticated' using errcode = 'P0001';
  end if;

  return query
    select
      cp.id,
      cp.nome,
      cp.email,
      cp.cpf,
      cp.celular,
      cp.nome_contato_alternativo,
      cp.celular_contato_alternativo,
      cp.endereco,
      cp.num_end,
      cp.bairro,
      cp.cep,
      cp.cidade,
      cp.estado,
      cp.complemento,
      cp.criado_em
    from public.cantina_profiles cp
    where cp.id = v_uid;

  if not found then
    raise exception 'profile_not_found' using errcode = 'P0001';
  end if;
end;
$$;

-- ============================================================
-- 5. RPC — dependentes
-- ============================================================

create or replace function public.fn_listar_meus_dependentes()
returns table (
  id_aluno uuid,
  nome_aluno text,
  unidade text,
  serie text,
  ativo boolean,
  saldo numeric,
  meta_saldo numeric,
  limite_saldo_baixo numeric
)
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
begin
  if v_uid is null then
    raise exception 'not_authenticated' using errcode = 'P0001';
  end if;

  return query
    select
      a.id_aluno,
      a.nome_completo_aluno,
      ref.unidade,
      a.serie,
      a.ativo,
      ref.saldo,
      ref.meta_saldo,
      ref.limite_saldo_baixo
    from public.aluno a
    join public.responsavel_aluno ra
      on ra.id_aluno = a.id_aluno
     and ra.id_usuario_responsavel = v_uid
    join lateral (
      select
        (array_agg(u.nome order by au.ativo desc, au.criado_em asc, au.id_unid asc))[1] as unidade,
        coalesce(sum(c.saldo) filter (where au.ativo), 0::numeric) as saldo,
        coalesce(max(c.meta_saldo) filter (where au.ativo), 50.00::numeric) as meta_saldo,
        coalesce(max(c.limite_saldo_baixo) filter (where au.ativo), 10.00::numeric) as limite_saldo_baixo,
        count(*) as unidades
      from public.aluno_unidade au
      join public.unidade u
        on u.id_unidade = au.id_unid
      left join public.carteira c
        on c.id_aluno = au.id_aluno
       and c.id_unid = au.id_unid
      where au.id_aluno = a.id_aluno
    ) ref on ref.unidades > 0
    order by a.nome_completo_aluno, a.id_aluno;
end;
$$;

-- Retorno muda → precisa recriar.
drop function if exists public.fn_consultar_dados_dependente(uuid);

create function public.fn_consultar_dados_dependente(p_id_aluno uuid)
returns table (
  id_aluno uuid,
  nome_aluno text,
  unidade text,
  serie text,
  ativo boolean,
  saldo numeric,
  meta_saldo numeric,
  limite_saldo_baixo numeric
)
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
begin
  if v_uid is null then
    raise exception 'not_authenticated' using errcode = 'P0001';
  end if;

  if not public.fn_is_responsavel_do_aluno(p_id_aluno) then
    raise exception 'not_authorized' using errcode = 'P0001';
  end if;

  return query
    select d.*
    from public.fn_listar_meus_dependentes() d
    where d.id_aluno = p_id_aluno;

  if not found then
    raise exception 'dependent_not_found' using errcode = 'P0001';
  end if;
end;
$$;

create or replace function public.fn_listar_produtos_dos_dependentes()
returns table (
  id_produto uuid,
  nome text,
  emoji text
)
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
begin
  if v_uid is null then
    raise exception 'not_authenticated' using errcode = 'P0001';
  end if;

  return query
    select p.id, p.nome, p.emoji
    from public.produto p
    where exists (
      select 1
      from public.itens_venda iv
      join public.venda v
        on v.id_venda = iv.id_venda
      join public.responsavel_aluno ra
        on ra.id_aluno = v.id_aluno
       and ra.id_usuario_responsavel = v_uid
      where iv.id_produto = p.id
        and iv.id_unid = p.id_unidade
        and v.status = 'paid'
    )
    order by p.nome;
end;
$$;

-- ============================================================
-- 6. RPC — histórico (assinatura nova; a antiga de 3 args é removida)
-- ============================================================

drop function if exists public.fn_historico_gastos_aluno(uuid, date, date);

create function public.fn_historico_gastos_aluno(
  p_id_aluno uuid,
  p_data_inicio date default null,
  p_data_fim date default null,
  p_id_produto uuid default null,
  p_limite int default null
)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
  v_result jsonb;
begin
  if v_uid is null then
    raise exception 'not_authenticated' using errcode = 'P0001';
  end if;

  if not public.fn_is_responsavel_do_aluno(p_id_aluno) then
    raise exception 'not_authorized' using errcode = 'P0001';
  end if;

  if p_data_inicio is not null and p_data_fim is not null and p_data_inicio > p_data_fim then
    raise exception 'invalid_periodo' using errcode = 'P0001';
  end if;

  if p_limite is not null and p_limite <= 0 then
    raise exception 'invalid_limite' using errcode = 'P0001';
  end if;

  with compras_base as (
    select
      v.id_venda,
      v.criado_em,
      v.id_aluno,
      a.nome_completo_aluno as nome_aluno,
      u.nome as unidade,
      (
        select coalesce(
          jsonb_agg(
            jsonb_build_object(
              'produto', p.nome,
              'emoji', p.emoji,
              'quantidade', iv.quantidade,
              'preco_unitario', iv.preco_unitario,
              'total', coalesce(iv.total_itens, iv.quantidade * iv.preco_unitario)
            )
            order by p.nome
          ),
          '[]'::jsonb
        )
        from public.itens_venda iv
        join public.produto p
          on p.id = iv.id_produto
         and p.id_unidade = iv.id_unid
        where iv.id_venda = v.id_venda
          and (p_id_produto is null or iv.id_produto = p_id_produto)
      ) as itens,
      (
        select coalesce(
          sum(coalesce(iv.total_itens, iv.quantidade * iv.preco_unitario)),
          0::numeric
        )
        from public.itens_venda iv
        where iv.id_venda = v.id_venda
          and (p_id_produto is null or iv.id_produto = p_id_produto)
      ) as total_filtrado
    from public.venda v
    join public.aluno a
      on a.id_aluno = v.id_aluno
    join public.unidade u
      on u.id_unidade = v.id_unid
    where v.id_aluno = p_id_aluno
      and v.status = 'paid'
      and (p_data_inicio is null or v.criado_em >= p_data_inicio::timestamp)
      and (p_data_fim is null or v.criado_em < (p_data_fim + 1)::timestamp)
      and (
        p_id_produto is null
        or exists (
          select 1
          from public.itens_venda iv2
          where iv2.id_venda = v.id_venda
            and iv2.id_produto = p_id_produto
        )
      )
    order by v.criado_em desc
    limit coalesce(p_limite, 2147483647)
  )
  select jsonb_build_object(
    'total_gasto', coalesce(sum(total_filtrado), 0::numeric),
    'quantidade_compras', count(*),
    'compras', coalesce(
      jsonb_agg(
        jsonb_build_object(
          'id_venda', id_venda,
          'data', criado_em,
          'id_aluno', id_aluno,
          'nome_aluno', nome_aluno,
          'unidade', unidade,
          'total', total_filtrado,
          'itens', itens
        )
        order by criado_em desc
      ),
      '[]'::jsonb
    )
  )
  into v_result
  from compras_base;

  return coalesce(
    v_result,
    jsonb_build_object('total_gasto', 0, 'quantidade_compras', 0, 'compras', '[]'::jsonb)
  );
end;
$$;

-- ============================================================
-- 7. RPC — edição de perfil e dependente (campos com allowlist)
-- ============================================================

create or replace function public.fn_atualizar_meu_perfil(
  p_nome text,
  p_celular text default null,
  p_nome_contato_alternativo text default null,
  p_celular_contato_alternativo text default null,
  p_endereco text default null,
  p_num_end text default null,
  p_bairro text default null,
  p_cep text default null,
  p_cidade text default null,
  p_estado text default null,
  p_complemento text default null
)
returns table (
  id uuid,
  nome text,
  email text,
  cpf text,
  celular text,
  nome_contato_alternativo text,
  celular_contato_alternativo text,
  endereco text,
  num_end text,
  bairro text,
  cep text,
  cidade text,
  estado text,
  complemento text,
  criado_em timestamptz
)
language plpgsql
volatile
security definer
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
  v_nome text := btrim(coalesce(p_nome, ''));
  v_celular text := nullif(regexp_replace(coalesce(p_celular, ''), '\D', '', 'g'), '');
  v_cel_alt text := nullif(regexp_replace(coalesce(p_celular_contato_alternativo, ''), '\D', '', 'g'), '');
  v_cep text := nullif(regexp_replace(coalesce(p_cep, ''), '\D', '', 'g'), '');
  v_estado text := nullif(upper(btrim(coalesce(p_estado, ''))), '');
begin
  if v_uid is null then
    raise exception 'not_authenticated' using errcode = 'P0001';
  end if;

  if char_length(v_nome) < 2 or char_length(v_nome) > 120 then
    raise exception 'invalid_nome' using errcode = 'P0001';
  end if;

  if v_celular is not null and char_length(v_celular) not between 10 and 11 then
    raise exception 'invalid_celular' using errcode = 'P0001';
  end if;

  if v_cel_alt is not null and char_length(v_cel_alt) not between 10 and 11 then
    raise exception 'invalid_celular_contato_alternativo' using errcode = 'P0001';
  end if;

  if v_cep is not null and char_length(v_cep) <> 8 then
    raise exception 'invalid_cep' using errcode = 'P0001';
  end if;

  if v_estado is not null and v_estado !~ '^[A-Z]{2}$' then
    raise exception 'invalid_estado' using errcode = 'P0001';
  end if;

  update public.cantina_profiles as cp
     set nome = v_nome,
         celular = v_celular,
         nome_contato_alternativo = nullif(btrim(coalesce(p_nome_contato_alternativo, '')), ''),
         celular_contato_alternativo = v_cel_alt,
         endereco = nullif(btrim(coalesce(p_endereco, '')), ''),
         num_end = nullif(btrim(coalesce(p_num_end, '')), ''),
         bairro = nullif(btrim(coalesce(p_bairro, '')), ''),
         cep = v_cep,
         cidade = nullif(btrim(coalesce(p_cidade, '')), ''),
         estado = v_estado,
         complemento = nullif(btrim(coalesce(p_complemento, '')), '')
   where cp.id = v_uid;

  if not found then
    raise exception 'profile_not_found' using errcode = 'P0001';
  end if;

  return query select * from public.fn_obter_meu_perfil();
end;
$$;

create or replace function public.fn_atualizar_dependente(
  p_id_aluno uuid,
  p_nome_completo text,
  p_serie text
)
returns table (
  id_aluno uuid,
  nome_aluno text,
  unidade text,
  serie text,
  ativo boolean,
  saldo numeric,
  meta_saldo numeric,
  limite_saldo_baixo numeric
)
language plpgsql
volatile
security definer
set search_path = ''
as $$
declare
  v_uid uuid := (select auth.uid());
  v_nome text := btrim(coalesce(p_nome_completo, ''));
  v_serie text := btrim(coalesce(p_serie, ''));
begin
  if v_uid is null then
    raise exception 'not_authenticated' using errcode = 'P0001';
  end if;

  if not public.fn_is_responsavel_do_aluno(p_id_aluno) then
    raise exception 'not_authorized' using errcode = 'P0001';
  end if;

  if char_length(v_nome) < 2 or char_length(v_nome) > 120 then
    raise exception 'invalid_nome' using errcode = 'P0001';
  end if;

  if char_length(v_serie) < 1 or char_length(v_serie) > 60 then
    raise exception 'invalid_serie' using errcode = 'P0001';
  end if;

  update public.aluno as a
     set nome_completo_aluno = v_nome,
         serie = v_serie
   where a.id_aluno = p_id_aluno;

  if not found then
    raise exception 'dependent_not_found' using errcode = 'P0001';
  end if;

  return query select * from public.fn_consultar_dados_dependente(p_id_aluno);
end;
$$;

-- ============================================================
-- 8. Permissões: anon não executa nenhuma RPC do responsável
-- ============================================================

revoke all on function public.fn_is_responsavel_do_aluno(uuid) from public, anon;
revoke all on function public.fn_is_aluno_org_member(uuid) from public, anon;
revoke all on function public.fn_obter_meu_perfil() from public, anon;
revoke all on function public.fn_listar_meus_dependentes() from public, anon;
revoke all on function public.fn_consultar_dados_dependente(uuid) from public, anon;
revoke all on function public.fn_listar_produtos_dos_dependentes() from public, anon;
revoke all on function public.fn_historico_gastos_aluno(uuid, date, date, uuid, int) from public, anon;
revoke all on function public.fn_atualizar_meu_perfil(text, text, text, text, text, text, text, text, text, text, text) from public, anon;
revoke all on function public.fn_atualizar_dependente(uuid, text, text) from public, anon;

grant execute on function public.fn_is_responsavel_do_aluno(uuid) to authenticated, service_role;
grant execute on function public.fn_is_aluno_org_member(uuid) to authenticated, service_role;
grant execute on function public.fn_obter_meu_perfil() to authenticated, service_role;
grant execute on function public.fn_listar_meus_dependentes() to authenticated, service_role;
grant execute on function public.fn_consultar_dados_dependente(uuid) to authenticated, service_role;
grant execute on function public.fn_listar_produtos_dos_dependentes() to authenticated, service_role;
grant execute on function public.fn_historico_gastos_aluno(uuid, date, date, uuid, int) to authenticated, service_role;
grant execute on function public.fn_atualizar_meu_perfil(text, text, text, text, text, text, text, text, text, text, text) to authenticated, service_role;
grant execute on function public.fn_atualizar_dependente(uuid, text, text) to authenticated, service_role;

-- ============================================================
-- 9. Conferência (executar manualmente após aplicar)
-- ============================================================
-- select p.proname, pg_get_function_identity_arguments(p.oid)
-- from pg_proc p join pg_namespace n on n.oid = p.pronamespace
-- where n.nspname = 'public' and p.proname like 'fn_%dependente%' or p.proname like 'fn_%perfil%'
-- order by 1;

notify pgrst, 'reload schema';

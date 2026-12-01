# Quickstart — Acompanhamento do Responsável

**Feature**: `001-acompanhamento-responsavel`
**Objetivo**: validar a entrega de ponta a ponta (banco → RPC → repositório → providers → telas) sem imprimir dados pessoais.

> **Pré-requisito bloqueante**: as migrações da Fase 0 (`contracts/supabase-rpc.md` §9 e §10) precisam estar aplicadas no projeto `hlsbvsznkbscldncafwr`. Sem elas, as RPCs novas retornam `PGRST202` e o app cai em `Failure.migrationMissing`.

---

## 0. Pré-requisitos

| Ferramenta | Versão esperada |
|---|---|
| Flutter | 3.50.1 (Dart 3.14.0) |
| Xcode / Android SDK | conforme plataforma alvo |
| Supabase CLI | opcional (inspeção local) |
| Chrome | para `flutter run -d chrome` |

```sh
flutter --version
flutter doctor -v
flutter pub get
```

---

## 1. Credenciais (sem commitar)

O app lê as credenciais de `--dart-define`, nunca de arquivo versionado.

### Opção recomendada: `.env` em JSON

Copie `.env.example` para `.env` (já ignorado pelo Git) e preencha:

```json
{
  "SUPABASE_URL": "https://SEU-PROJETO.supabase.co",
  "SUPABASE_ANON_KEY": "SUA-CHAVE-PUBLICAVEL-OU-ANON"
}
```

Depois passe o arquivo inteiro ao Flutter:

```sh
flutter run -d chrome --dart-define-from-file=.env
```

### Alternativa: variáveis de ambiente

```sh
# valores ficam no .env local (não versionado) ou no seu gerenciador de segredos
export SUPABASE_URL="https://hlsbvsznkbscldncafwr.supabase.co"
export SUPABASE_ANON_KEY="<anon-key>"
```

- `.env` **deve** entrar no `.gitignore` antes do primeiro commit da feature.
- Nunca cole a chave em documentação, issue, print de tela ou log.
- A `anon key` é pública por design, mas continua sendo configuração de ambiente.

---

## 2. Banco: conferir que a Fase 0 foi aplicada

Via Supabase MCP (read-only), confirme que as RPCs existem e que as policies permissivas sumiram:

```sql
-- RPCs esperadas
select p.proname, pg_get_function_identity_arguments(p.oid) as args
from pg_proc p join pg_namespace n on n.oid = p.pronamespace
where n.nspname = 'public'
  and p.proname in (
    'fn_is_responsavel_do_aluno',
    'fn_obter_meu_perfil',
    'fn_listar_meus_dependentes',
    'fn_consultar_dados_dependente',
    'fn_listar_produtos_dos_dependentes',
    'fn_historico_gastos_aluno',
    'fn_atualizar_meu_perfil',
    'fn_atualizar_dependente'
  )
order by p.proname;

-- policies permissivas que não podem existir
select tablename, policyname, qual
from pg_policies
where schemaname = 'public' and qual = 'true'
order by tablename;

-- anon não deve executar as RPCs do responsável
select routine_name, grantee, privilege_type
from information_schema.routine_privileges
where routine_schema = 'public'
  and routine_name like 'fn_%'
  and grantee = 'anon'
order by routine_name;
```

**Aprovado quando**: as 8 funções aparecem, a segunda consulta não retorna tabelas sensíveis e `anon` não tem `EXECUTE` nas RPCs do responsável.

---

## 3. Banco: sessão de teste

Login está fora do escopo do app, então a sessão precisa existir antes de abrir as telas.

Opção A — usuário real já vinculado (recomendado para demo):

1. Faça login no app/PDV existente com a conta do responsável de demonstração.
2. A sessão fica persistida pelo `supabase_flutter`; ao abrir este app, o `SessionGate` encontra o usuário.

Opção B — criar sessão manual via MCP (apenas ambiente de demo):

```sql
-- read-only: identificar o responsável de demo e seus vínculos (sem PII)
select
  (select count(*) from public.responsavel_aluno ra
     where ra.id_usuario_responsavel = p.id) as vinculos,
  (select count(*) from public.cantina_profiles cp where cp.id = p.id) as perfis
from public.cantina_profiles p
where p.role = 'responsavel';
```

Se `vinculos = 0`, **não prossiga**: crie o vínculo `responsavel_aluno` para a conta de demo antes de testar (migração/seed requer aprovação).

---

## 4. Smoke test das RPCs (sem PII)

Execute como o usuário autenticado (o MCP usa a service role; para testar `auth.uid()` use o app ou um JWT de teste). Os valores abaixo são apenas forma/contagem.

```sql
-- lista de dependentes: deve retornar só os do responsável logado
select
  count(*)                      as dependentes,
  count(*) filter (where ativo)  as ativos,
  min(saldo)                    as menor_saldo,
  max(saldo)                    as maior_saldo
from public.fn_listar_meus_dependentes();

-- histórico do primeiro dependente, últimos 30 dias
select
  (j->>'quantidade_compras')::int as compras,
  (j->>'total_gasto')::numeric    as total
from (
  select public.fn_historico_gastos_aluno(
    (select id_aluno from public.fn_listar_meus_dependentes() limit 1),
    current_date - 30,
    current_date,
    null,
    10
  ) as j
) s;

-- isolamento: um aluno sem vínculo deve falhar com not_authorized
select public.fn_consultar_dados_dependente('00000000-0000-0000-0000-000000000000');
```

**Aprovado quando**: contagens coerentes, `historico` retorna JSON com `compras[]` e o aluno inexistente/sem vínculo levanta `not_authorized`/`dependent_not_found` (nunca dados de terceiros).

---

## 5. Rodar o app

```sh
dart run build_runner build --delete-conflicting-outputs

flutter run -d chrome --dart-define-from-file=.env
```

Se preferir variáveis de ambiente:

```sh
flutter run -d chrome \
  --dart-define=SUPABASE_URL="$SUPABASE_URL" \
  --dart-define=SUPABASE_ANON_KEY="$SUPABASE_ANON_KEY"
```

Android:

```sh
flutter run -d <device-id> --dart-define-from-file=.env
```

Sem sessão, o app mostra o estado "sessão necessária" (esperado; login fora de escopo).

### VS Code

`.vscode/launch.json` já traz as configurações **Cantina Fácil**, **Cantina Fácil (Chrome)** e **Cantina Fácil (release)**, todas com `--dart-define-from-file=.env`. Basta preencher o `.env` e usar **Run and Debug**; nenhuma credencial fica no arquivo de launch.

---

## 6. Roteiro de aceite manual (mapeado à spec)

| # | Ação | Resultado esperado |
|---|---|---|
| 1 | Abrir `/inicio` com sessão de responsável | Saudação, resumo do responsável e cards dos dependentes vinculados |
| 2 | Conferir saldo e status | Saldo em BRL; `saldoBaixo` quando `saldo < limite_saldo_baixo`; inativo quando `ativo = false` |
| 3 | Alternar dependente no seletor | Conteúdo de compras recentes muda sem recarregar a página |
| 4 | Tocar em "Ver histórico" | Abre a aba de histórico com o filho pré-selecionado |
| 5 | Filtrar por período e por produto | Lista e resumo (`total_gasto`, `quantidade_compras`, `produto_favorito`) refletem o filtro em ≤ 2 s |
| 6 | Selecionar "Todos os filhos" | Compras agregadas dos dependentes vinculados |
| 7 | Abrir `/dados` | Nome, contato, endereço e dependentes; CPF/e-mail/instituição somente leitura |
| 8 | Editar telefone/endereço e salvar | Botão pendente durante o submit; sucesso invalida e recarrega; erro preserva os valores digitados |
| 9 | Editar nome/ano-turma de um dependente | Só os campos editáveis mudam; instituição/ativo permanecem |
| 10 | Alternar abas | Estado de cada aba preservado (`IndexedStack`) |
| 11 | Escala de texto 200% | Sem overflow; alvos de toque ≥ 48dp |
| 12 | Sem sessão | Estado "sessão necessária"; nenhuma query disparada |

---

## 7. Testes automatizados

```sh
flutter analyze          # comparar com baseline: 10 infos preexistentes
flutter test             # unit + widget + parsing de fixtures
flutter build web --dart-define-from-file=.env   # build de produção
```

Esperado:

- Nenhum problema novo no `analyze` além dos 10 `deprecated_member_use` do baseline.
- `flutter test` verde, sem acesso à rede (repositório fake + fixtures).

---

## 8. Verificação de segurança (SC-008)

- Usuário responsável A não consegue ver dados do aluno de B: `fn_consultar_dados_dependente(<aluno_de_B>)` → `not_authorized`.
- `select * from aluno` como `authenticated` sem vínculo não retorna linhas (após §10).
- `anon` não executa RPCs do responsável (42501).
- Logs do app não contêm nome completo, CPF, telefone ou endereço.

---

## 9. Problemas comuns

| Sintoma | Causa provável | Ação |
|---|---|---|
| `PGRST202` / `migrationMissing` | migração da Fase 0 não aplicada | aplicar migração aprovada |
| `not_authenticated` | sem sessão Supabase | refazer login no app de origem; conferir `SessionGate` |
| `not_authorized` em dependente válido | vínculo ausente ou `fn_is_responsavel_do_aluno` não corrigida | conferir §2 e `responsavel_aluno` |
| Lista vazia de dependentes | conta sem vínculo ativo | criar vínculo (requer aprovação) |
| `flutter analyze` com novos infos | uso de `flutter/material.dart` ou `withOpacity` | usar `material_ui.dart` + `withValues(alpha:)` |
| build_runner falha na geração | conflito de `analyzer` entre geradores | usar a stack do `research.md` (mutations são nativas; não adicionar `riverpod_mutations_generator`) |
| Produto sem emoji | `produto.emoji` nulo | fallback de ícone/inicial é esperado |

---

## 10. Rollback (se a Fase 0 causar regressão)

1. Recriar as policies `"Leitura autenticada *"` removidas em §10 do contrato (documentadas em `schema.md`).
2. Manter as colunas aditivas (inofensivas) e as RPCs novas.
3. Reverter o app para o commit anterior; nenhuma migração destrutiva foi usada.

> Guarde o SQL exato das policies originais antes de aplicar a migração de RLS.

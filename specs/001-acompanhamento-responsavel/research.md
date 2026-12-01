# Research — Acompanhamento do Responsável

**Feature**: `001-acompanhamento-responsavel`
**Data**: 2026-11-30
**Insumos**: `spec.md`, `schema.md`, constitution, documentação oficial (Riverpod 3, go_router 18, supabase_flutter 2.18, Material 3).

## Decisões

### D1. Acesso a dados: RPC-first com `SECURITY DEFINER`

**Decisão**: o app acessa dados sensíveis exclusivamente por RPCs no Postgres (Supabase), não por `select` direto nas tabelas.

**Rationale**:
- O schema já nasceu com RPCs para esta feature (`fn_consultar_dados_dependente`, `fn_historico_gastos_aluno`), mas estão quebradas/incompletas.
- As policies `"Leitura autenticada *"` com `USING (true)` expõem todos os dados a qualquer autenticado; consultar tabelas direto perpetuaria o problema.
- RPC `SECURITY DEFINER` com checagem explícita de `auth.uid()` + vínculo permite remover as policies permissivas sem dar `SELECT` amplo ao responsável.
- Reduz a superfície de RLS: o app precisa apenas executar funções e ler o próprio `cantina_profiles`.

**Alternativas rejeitadas**:
- PostgREST direto com joins embutidos: exigiria policies amplas em `aluno`, `carteira`, `venda`, `itens_venda`; mais difícil de auditar e de manter o isolamento.
- Manter RLS permissivo e filtrar no cliente: viola constitution VII e SC-008.

### D2. Autenticação

**Decisão**: o app assume sessão Supabase já existente (persistida pelo `supabase_flutter`). Login/cadastro continuam fora de escopo.

**Rationale**: spec e constitution delimitam login como fora de escopo; o vínculo e a conta já existem.

**Consequência**: `main.dart` inicializa o Supabase e um `SessionGate` exibe estado "sessão necessária" quando não há usuário. Para demo/integração manual é preciso semear uma sessão (ver `quickstart.md`). Testes usam repositório fake, sem sessão real.

### D3. Estado: Riverpod 3 + codegen; mutations nativas

**Decisão**: `flutter_riverpod ^3.5.0`, `riverpod_annotation ^4.0.8`, geração com `riverpod_generator ^4.0.10`; efeitos com a **API nativa de mutations do Riverpod 3.5** (`Mutation`, `MutationState`, `MutationIdle/Pending/Success/Error` em `package:riverpod/experimental/mutation.dart`), confinada em `presentation/mutations/`.

**Histórico**: a escolha inicial era `riverpod_mutations_annotation ^2.0.1` + `riverpod_mutations_generator ^2.0.1`. A combinação é **irresolvível** neste toolchain (verificado contra o pub.dev em 2026-11-30):

- `riverpod_mutations_generator 2.0.1` exige `analyzer >=8.1.1 <12.0.0`.
- `riverpod_generator 4.0.10` exige `analyzer >=13.0.0 <15.0.0`.
- Baixar para `riverpod_generator 4.0.3` (analyzer `^9`) força `riverpod 3.2.1`, que depende de `test ^1.0.0`; com o `flutter_test` do SDK (test_api 0.7.14 / matcher 0.12.20) a resolução exige `analyzer >=13` — e ainda conflita com `realtime_client` do Supabase (`web_socket_channel ^3` vs `<3`).
- `dependency_overrides` não resolve: o conflito de `analyzer` é real e quebraria `flutter test`.

**Rationale**: a API nativa cobre exatamente o contrato (idle/pending/success/error, `run(ref, cb)`, `reset`) sem dependência adicional nem `isLoading` manual. Decisão aprovada pelo usuário em 2026-11-30 após o bloqueio.

**Consequência**: não usar `@mutation`/`@mutationPair`; escrever `Mutation<T>` como campo/provider em `presentation/mutations/`, observado com `ref.watch(mutation)` e disparado com `mutation.run(ref, (tsx) async { ... })`.

### D4. Navegação

**Decisão**: `go_router ^18.1.4` com `StatefulShellRoute.indexedStack` e três branches (`/inicio`, `/dados`, `/historico`).

**Rationale**: preserva estado das abas (SC-010), deep links e teste de navegação.

### D5. Valores monetários

**Decisão**: Postgres `numeric` → DTO `String`/`num` → value object `Money` em **centavos** (`int`), arredondando com `(valor * 100).round()`.

**Rationale**: evita erro de ponto flutuante; `intl.NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$')` formata a partir dos centavos.

### D6. Datas

**Decisão**: `timestamptz` em UTC → converter para `America/Sao_Paulo` na apresentação; filtros de período enviados como data local (`yyyy-MM-dd`) e interpretados no fuso local.

**Rationale**: consistência com `dd/MM/yy` e `dd/MM/yy 'às' HH:mm` do design.

### D7. Histórico e resumo

**Decisão**: estender `fn_historico_gastos_aluno` para aceitar `p_id_produto` e devolver `id_aluno`, `nome_aluno`, `emoji`; o app calcula `total_gasto`, `quantidade_compras` e `produto_favorito` no domain a partir das compras retornadas. "Todos os filhos" chama a RPC por filho e agrega no app.

**Rationale**:
- Uma única fonte de verdade (lista de compras) evita divergência entre resumo e lista.
- O filtro de produto precisa afetar o resumo; calcular no app garante coerência.
- Evita uma RPC nova para "todos os filhos".

**Alternativa rejeitada**: agregação no banco separada da lista — duplicaria regra e poderia divergir.

### D8. Seleção de filho, filtros e abas

**Decisão**: estado síncrono em `Notifier` (`filhoSelecionadoProvider`, `historicoFiltrosProvider`), não em mutation.

**Rationale**: não são efeitos colaterais; constitution III reserva mutation para submits.

### D9. Edição de dados cadastrais

**Decisão**: RPCs `SECURITY DEFINER` `fn_atualizar_meu_perfil` e `fn_atualizar_dependente`, chamadas por mutations isoladas.

**Campos editáveis**:
- Responsável: `nome`, `celular`, `nome_contato_alternativo`, `celular_contato_alternativo` e endereço (`endereco`, `num_end`, `bairro`, `cep`, `cidade`, `estado`, `complemento`).
- Dependente: `nome_completo_aluno`, `serie`.
- Somente leitura: `email`, `cpf`, `role`, `ativo`, instituição/unidade (mudança é administrativa).

**Rationale**: evita expor `UPDATE` amplo em `cantina_profiles`/`aluno` e impede escalada de papel.

### D10. Tema e tipografia

**Decisão**: `ThemeData` Material 3 com `ColorScheme` explícito (hex do Figma) + `ThemeExtension<AppSemanticColors>` (`success`, `successContainer`, `progressTrack`). Fonte Inter empacotada em `assets/fonts` (sem `google_fonts` em runtime).

**Rationale**: tokens exatos, offline, testável; `ColorScheme.fromSeed` distorce a paleta.

### D11. Ícones e assets

**Decisão**: ícones Material (`Icons.*`) no lugar dos Lucide; logo exportado do Figma (`31:1540`) como PNG em `assets/images/`. Produto usa `produto.emoji` quando presente e cai para `Icons.bakery_dining`/`CircleAvatar` com inicial quando nulo.

**Rationale**: Material-first (constitution V); emoji é ilustração, não ícone semântico.

### D12. Import de Material

**Decisão**: usar `package:material_ui/material_ui.dart` (já usado no projeto e dependência do `flutter_riverpod`), não `package:flutter/material.dart`; usar `withValues(alpha:)` em vez de `withOpacity`.

**Rationale**: `material.dart`/`withOpacity` são a origem dos 10 `deprecated_member_use` do baseline do Flutter 3.50.

### D13. Testes

**Decisão**:
- Unit: `Money`, agregação de resumo, filtros, mapeadores DTO→domain, `Failure`.
- Widget: páginas e widgets com `ProviderScope(overrides: [...])` e repositório fake; sem rede.
- Contrato de dados: testes de parsing dos JSONs reais das RPCs (fixtures).
- `flutter analyze` comparado ao baseline de 10 infos.

### D14. Migração de banco

**Decisão**: uma migração aditiva na Fase 0 (colunas + correção + RPCs) e uma migração de endurecimento de RLS. A segunda só após aprovação explícita, por poder afetar o PDV.

**Rationale**: `list_migrations` está vazio (schema manual); é a primeira migração registrada. Sem histórico, qualquer DDL precisa ser revisada com cuidado.

### D15. Parsing dos payloads

**Decisão**: DTOs com `fromMap` manual (helpers tolerantes a `int`/`double`/`String` em `numeric`), sem `freezed`/`json_serializable`.

**Rationale**: os payloads são pequenos e vêm de RPCs fixas; o codegen já mostrou atrito de versões neste toolchain (`riverpod_generator` x analyzer) e `freezed` adicionaria outro build. Os testes usam fixtures JSON com o formato real do PostgREST.

**Consequência**: o item de compra não tem `id_produto` no payload da RPC — só `produto`, `emoji`, `quantidade`, `preco_unitario` e `total`. O domínio (`ItemCompra`) reflete isso e usa o nome como identidade de exibição.

## Versões verificadas (pub.dev, 2026-11-30)

| Pacote | Versão |
|---|---|
| flutter_riverpod | 3.5.0 |
| riverpod | 3.5.0 |
| riverpod_annotation | 4.0.8 |
| riverpod_generator | 4.0.10 |
| supabase_flutter | 2.18.3 |
| go_router | 18.1.4 |
| intl | 0.20.3 |
| build_runner | 2.17.1 |

Dart SDK do projeto: `^3.13.3` (Flutter 3.50.1 / Dart 3.14.0).

> `riverpod_lint`/`custom_lint` ficaram de fora: `riverpod_lint 3.2.0` exige
> `analyzer >=13` e `custom_lint 0.8.1` exige `analyzer_plugin ^0.13`, que não
> resolvem juntos. Os lints do Riverpod não são requisito da feature.

## Pendências resolvidas

- **Schema real**: documentado em `schema.md`.
- **Como o responsável acessa dados**: RPCs `SECURITY DEFINER` escopadas por `auth.uid()`.
- **Meta e limite de saldo baixo**: colunas em `carteira` com defaults 50,00 e 10,00, editáveis por configuração futura.
- **Instituição/ano-turma**: `unidade.nome` + `aluno.serie`.
- **Produto favorito**: cálculo no app.
- **Múltiplas unidades por aluno**: Home agrega saldo e usa a unidade ativa mais antiga; documentado como premissa.

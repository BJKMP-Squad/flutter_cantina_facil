# Tasks: 001-acompanhamento-responsavel

**Input**: Design documents from `/specs/001-acompanhamento-responsavel/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/, design.md, quickstart.md

**Status**: Implementação automatizada concluída; aceite manual e ajustes finais pendentes.

## Phase 1: Setup

- [x] T001 Adicionar dependências Flutter/Riverpod/Supabase/go_router/intl/validatorless em `pubspec.yaml`
- [x] T002 Adicionar `.env` ao `.gitignore` e criar `.env.example`
- [x] T003 Adicionar logo e fontes Inter em `assets/` e `pubspec.yaml`
- [x] T004 Configurar `build_runner` e gerar código Riverpod
- [x] T005 Criar `.vscode/launch.json` com `--dart-define-from-file=.env`

## Phase 2: Fundação

- [x] T006 Implementar tema Material 3 em `lib/app/theme/`
- [x] T007 Implementar `Failure`, formatadores BRL/data/entrada em `lib/core/`
- [x] T008 Implementar widgets reutilizáveis em `lib/core/ui/`
- [x] T009 Implementar providers Supabase e sessão em `lib/core/`

## Phase 3: Domain

- [x] T010 Implementar entidades, `Money`, `StatusDependente`, filtros e repositório em `lib/features/responsavel/domain/`
- [x] T011 Implementar view models e mappers em `lib/features/responsavel/presentation/`
- [x] T012 Implementar validadores de formulário em `lib/features/responsavel/presentation/validators/`

## Phase 4: Data

- [x] T013 Implementar DTOs manuais, mappers e data source Supabase em `lib/features/responsavel/data/`
- [x] T014 Implementar repositório Supabase e fake para testes
- [x] T015 Adicionar fixtures JSON reais em `test/features/responsavel/data/fixtures/`

## Phase 5: Providers, mutations e navegação

- [x] T016 Implementar providers Riverpod em `lib/features/responsavel/presentation/providers/`
- [x] T017 Implementar mutations nativas em `lib/features/responsavel/presentation/mutations/`
- [x] T018 Implementar `go_router`, shell e redirect em `lib/app/router/`
- [x] T019 Implementar `CantinaFacilApp` e `main.dart`

## Phase 6: Páginas e widgets

- [x] T020 Implementar Home em `lib/features/responsavel/presentation/pages/home_page.dart`
- [x] T021 Implementar Dados Cadastrais em `lib/features/responsavel/presentation/pages/dados_cadastrais_page.dart`
- [x] T022 Implementar Histórico em `lib/features/responsavel/presentation/pages/historico_page.dart`
- [x] T023 Implementar widgets de composição em `lib/features/responsavel/presentation/widgets/`
- [x] T024 Implementar login de teste em `lib/features/responsavel/presentation/pages/login_page.dart`
- [x] T025 Criar usuário de teste no Supabase com CPF válido e vínculo de responsável

## Phase 7: Verificação automatizada

- [x] T026 Rodar `dart run build_runner build`
- [x] T027 Rodar `flutter analyze` (0 problemas)
- [x] T028 Rodar `flutter test` (227 testes)
- [x] T029 Rodar `flutter build web --dart-define-from-file=.env`

## Phase 8: Aceite e polimento

- [ ] T030 Rodar o roteiro manual de `quickstart.md` com usuário real
- [ ] T031 Validar escala de texto em 200% sem overflow
- [ ] T032 Revisar lista do histórico para grande volume, se necessário
- [x] T033 Atualizar `data-model.md` para remover `produtoId`
- [x] T034 Atualizar `spec.md` para status implementado
- [ ] T035 Marcar aceite final e encerrar o ciclo Spec Kit

## Pendências funcionais identificadas

- [x] T036 Exibir contato alternativo na Home
- [x] T037 Exibir instituição nos itens do histórico
- [x] T038 Pré-selecionar o filho ao navegar da Home para o Histórico
- [ ] T039 Confirmar tempo de resposta dos critérios SC-001 a SC-005 com backend real
- [ ] T040 Confirmar SC-009 com escala de texto em 200%

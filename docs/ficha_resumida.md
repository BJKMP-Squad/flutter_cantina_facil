# Ficha Resumida de Entrega — LDDM (5º Semestre)

## Identificação

- **Nome do produto:** Cantina Fácil
- **Turma:** 8ª Turma DSM - 5º Semestre 2026
- **Docente:** Esdras Bezerra da Silva
- **Data da apresentação:** 04/12/2026
- **Repositório principal:** [**Cantina Fácil**](https://github.com/BJKMP-Squad/flutter_cantina_facil)
- **Outros links necessários (API/backend, se separados):** Não há repositório de backend separado; a aplicação utiliza diretamente o Supabase (Supabase Auth + Data API via PostgREST + PostgreSQL), como em `https://hlsbvsznkbscldncafwr.supabase.co/rest/v1/`.
- **Commit ou tag da versão apresentada:** [**Apresentação**](https://github.com/BJKMP-Squad/flutter_cantina_facil) *(substituir pela URL direta do commit ou tag da versão apresentada)*

## Equipe e Contribuições

| Integrante                  | Responsabilidades e contribuições principais |
|-----------------------------|----------------------------------------------|
| Bruno Eduardo Rodrigues     | Desenvolvedor                                |
| Jamila Moraes Cardoso       | PO - Backend                                 |
| Karina Oliveira Santos      | Desenvolvedora                               |
| Marcos Rogerio Zambom       | Pesquisa de tecnologias                      |
| Patrik E. Beck F.           | Documentação                                 |

## Resumo do Produto

- **Problema atendido:** Do lado das famílias, crianças perdem dinheiro ou cartões e os responsáveis não têm visibilidade simples e à distância sobre o saldo e os gastos. Do lado da cantina, há sobrecarga operacional com anotações manuais em caderno, falta de centralização dos créditos dos alunos e trabalho manual para prestar informações aos responsáveis.
- **Público-alvo:** Responsáveis financeiros pelos alunos (ex.: perfil Carlos Eduardo) e equipe/gestão da cantina escolar (operadores de caixa e gestores de unidades, ex.: perfil Leila Denise Porfirio da Silva).
- **Proposta de valor:** Tornar a gestão da cantina escolar mais ágil, segura e transparente em uma única plataforma, unindo PDV rápido com desconto em crédito pré-pago e consulta de saldo/compras em tempo real pelos responsáveis, substituindo controles manuais por dados reais.
- **Jornada principal do MVP:** Login no aplicativo -> seleção/troca de unidade da cantina (exibindo apenas os produtos vinculados àquela unidade) -> registro de venda no PDV descontando do saldo do aluno -> consulta pelo responsável do saldo restante, histórico de compras e gastos.
- **O que está implementado:**
    - Aplicativo Flutter (`flutter_cantina_facil` v1.0.0+1) com navegação via `go_router`, gerenciamento de estado com Riverpod (`flutter_riverpod`, `riverpod_annotation`, `riverpod_generator`), fontes via `google_fonts`, `url_launcher` e ícone adaptativo Android configurado.
    - Fluxo de autenticação com Supabase Auth (`supabase_flutter` / `supabase_auth_ui`) e sessão via JWT.
    - Módulo de PDV (Ponto de Venda) para localização do aluno, seleção de produtos, registro de compra e atualização de saldo.
    - Troca de unidade com filtragem de catálogo por unidade vinculada.
    - Módulo de acompanhamento do responsável com visualização de saldo, histórico de compras e gastos.
    - Modelagem completa no PostgreSQL no Supabase (`organizacao`, `unidade`, `membros_organizacao`, `membro_unidade`, `aluno`, `aluno_unidade`, `responsavel_aluno`, `carteira`, `transferencia_carteira`, `produto`, `estoque`, `venda`, `itens_venda`, `pagamento_venda`, `movimentacao_carteira`, `cantina_profiles`).
- **Limitações conhecidas / o que não foi concluído:** Refinamentos adicionais de fluxos administrativos/operacionais avançados, integrações externas complementares e testes automatizados abrangentes podem ser expandidos nas próximas iterações do projeto.

## Tecnologias e Arquitetura

- **Aplicativo:** Flutter / Dart SDK `^3.14.0` (pacote `flutter_cantina_facil` `1.0.0+1`; `flutter_riverpod`, `riverpod_annotation`, `go_router`, `supabase_flutter`, `supabase_auth_ui`, `google_fonts`, `url_launcher`).
- **Backend escolhido:** Supabase (BaaS), utilizando Supabase Auth para autenticação e a Data API (PostgREST) para expor endpoints RESTful diretamente sobre o banco de dados sem necessidade de API própria dedicada.
- **Banco de dados:** PostgreSQL (`Primary Database` gerenciado pelo Supabase), com chaves estrangeiras, restrições `CHECK` e políticas de segurança em nível de linha (RLS).
- **Autenticação e regras de acesso:** Autenticação via Supabase Auth gerando token JWT enviado nas requisições à API REST; controle de acesso por permissões e políticas RLS no PostgreSQL, além de perfis e vínculos modelados em `cantina_profiles`, `membros_organizacao`, `membro_unidade` e `responsavel_aluno`.
- **Diagrama ou descrição breve do fluxo de dados:** O usuário faz login no app Flutter via Supabase Auth e recebe um token JWT. As telas (PDV e Consulta de Créditos) enviam requisições acompanhadas do JWT para a API REST do Supabase (PostgREST), que encaminha as operações ao PostgreSQL. O RLS valida as políticas de acesso do usuário antes de executar a leitura ou escrita, e o resultado retorna pela API REST para atualizar o estado reativo do aplicativo Flutter.

## Como Executar a Demonstração

1. **Pré-requisitos e configuração (sem incluir segredos):**
    - Flutter SDK compatível com Dart `^3.14.0` e emulador Android (ou dispositivo físico com depuração USB ativada).
    - Clonar o repositório `https://github.com/BJKMP-Squad/flutter_cantina_facil.git`.
    - Rodar `flutter pub get` e, se necessário, `dart run build_runner build --delete-conflicting-outputs`.
    - Configurar a URL do projeto Supabase (`https://hlsbvsznkbscldncafwr.supabase.co`) e a chave pública (`anon key`) conforme o arquivo de configuração do app (sem commitar segredos).
2. **Como iniciar o backend / acessar o projeto Supabase:**
    - O ambiente Supabase (Auth, Data API/PostgREST e PostgreSQL com RLS) já está hospedado em nuvem; não é necessário iniciar servidor local.
3. **Como executar o aplicativo:**
    - Iniciar o emulador ou conectar o dispositivo Android e executar `flutter run`.
4. **Credenciais ou usuário de demonstração (não utilizar conta pessoal):**
    - **E-mail:** `Admin@teste.com`
    - **Senha:** `123456`
    - **CPF:** `12345678901`
    - **Senha:** `123456`
5. **Dados e passos para reproduzir a jornada:**
    - 1. Abrir o app e autenticar com o usuário de demonstração.
    - 2. Na tela de PDV, localizar o cadastro do aluno (ex.: Dudu), selecionar produtos e registrar a compra, observando o desconto no saldo e o registro da venda.
    - 3. Alternar entre unidades no app para verificar que apenas os produtos vinculados à unidade selecionada são exibidos.
    - 4. Acessar a visão do responsável para conferir o saldo restante, a última compra registrada e o acompanhamento de gastos.
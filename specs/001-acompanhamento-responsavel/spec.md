# Feature Specification: Acompanhamento do Responsável

**Feature Branch**: `001-acompanhamento-responsavel`

**Created**: 2026-11-30

**Status**: Implementado (pendente aceite manual via quickstart)

**Input**: User description: "Feature 001 — Acompanhamento do responsável (Cantina Fácil): responsáveis acompanham saldo e compras dos filhos; três jornadas (Home, Dados cadastrais, Histórico de compras); edição de dados cadastrais; histórico somente leitura; recarga e exportação PDF fora de escopo."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Consultar filhos e saldo na Home (Priority: P1)

Um responsável autenticado abre o app e vê uma saudação, seus dados de contato e a lista dos filhos vinculados com o saldo atual de cada um. Ao selecionar um filho, o card principal mostra instituição, ano/turma, status, saldo, meta e as compras recentes daquele filho. Se o saldo estiver baixo, um alerta textual e visual aparece.

**Why this priority**: É o núcleo da feature. Sem a Home, o responsável não consegue saber quanto o filho tem nem o que ele comprou. Entrega valor sozinha.

**Independent Test**: Autenticar um responsável com ao menos um filho vinculado, abrir a Home e verificar que os dados do responsável, a lista de filhos com saldo, o card do filho selecionado e as compras recentes aparecem corretamente. Alternar a seleção de filho e confirmar que os dados mudam sem recarregar a tela inteira.

**Acceptance Scenarios**:

1. **Given** um responsável autenticado com dois filhos vinculados, **When** ele abre a Home, **Then** vê a saudação com seu nome, seus dados de contato e os dois filhos com o saldo atual de cada um.
2. **Given** a Home aberta com um filho selecionado, **When** o responsável seleciona outro filho, **Then** saldo, status, meta, instituição, ano/turma e compras recentes passam a refletir o filho escolhido, sem recarregar a tela inteira.
3. **Given** um filho com saldo abaixo do limite de referência, **When** o card desse filho é exibido, **Then** o estado "Saldo baixo" aparece por texto e por elemento visual (não apenas por cor).
4. **Given** um filho com saldo igual ou acima do limite de referência, **When** o card é exibido, **Then** o estado "Ativo" aparece sem alerta de saldo baixo.
5. **Given** um responsável sem compras recentes para o filho selecionado, **When** a Home é exibida, **Then** a área de compras recentes mostra um estado vazio informativo.

---

### User Story 2 - Consultar o histórico de compras com filtros (Priority: P2)

O responsável abre o histórico, escolhe um filho ou "Todos os filhos", aplica filtros de período e produto, e consulta um resumo de consumo (total gasto, quantidade de compras e produto favorito) junto de uma lista detalhada ordenada da compra mais recente para a mais antiga.

**Why this priority**: Complementa a Home com visão analítica e detalhada. Depende dos mesmos dados de compras, então é a segunda entrega mais valiosa.

**Independent Test**: Abrir o histórico de um responsável com compras registradas, alternar entre "Todos os filhos" e um filho específico, aplicar um período e um produto, e conferir que o resumo e a lista refletem os filtros, com ordenação decrescente e contagem correta.

**Acceptance Scenarios**:

1. **Given** um responsável com compras registradas, **When** ele abre o histórico, **Then** vê o resumo de consumo e a lista detalhada da compra mais recente para a mais antiga.
2. **Given** o histórico aberto em "Todos os filhos", **When** o responsável seleciona um filho específico, **Then** o resumo e a lista passam a considerar apenas as compras desse filho.
3. **Given** o histórico com um período aplicado, **When** o responsável aplica um filtro de produto, **Then** o resumo (total gasto, quantidade de compras e produto favorito) e a lista são recalculados com os dois filtros.
4. **Given** um período sem compras, **When** o filtro é aplicado, **Then** a lista mostra um estado vazio e o resumo indica ausência de consumo.
5. **Given** a lista exibida, **When** o responsável observa os itens, **Then** cada item informa data, aluno, instituição, produto, quantidade e valor, e a contagem total de compras é visível.

---

### User Story 3 - Consultar e editar dados cadastrais (Priority: P3)

O responsável consulta seus dados, contato alternativo, endereço e dependentes. Ele pode editar os dados do responsável, o endereço e os dependentes existentes; ao salvar, a interface mostra o estado pendente, confirma o sucesso ou exibe um erro, e o valor atualizado aparece na tela.

**Why this priority**: Fecha a feature com autonomia cadastral, mas depende da Home para ser navegável e tem menos impacto imediato que saldo/histórico.

**Independent Test**: Abrir dados cadastrais, editar o telefone principal e salvar; verificar o estado pendente, a confirmação de sucesso e o novo valor refletido. Repetir para endereço e para um dependente existente.

**Acceptance Scenarios**:

1. **Given** um responsável autenticado, **When** ele abre dados cadastrais, **Then** vê seus dados, contato alternativo, endereço e a lista de dependentes com instituição, ano/turma e status.
2. **Given** a tela de dados cadastrais, **When** o responsável edita um campo permitido e confirma, **Then** a interface mostra estado pendente e, ao concluir, sucesso com o novo valor visível.
3. **Given** uma edição que falha, **When** o erro retorna, **Then** a interface exibe uma mensagem clara, mantém os dados anteriores e permite tentar novamente.
4. **Given** um dependente em estado de saldo baixo, **When** a lista de dependentes é exibida, **Then** o status é legível por texto, não apenas por cor.

---

### Edge Cases

- Responsável sem nenhum dependente vinculado: a Home e os dados cadastrais mostram estado vazio explicativo, sem erro.
- Filho sem compras: compras recentes e histórico mostram estado vazio informativo.
- Saldo exatamente no limite de referência: não é considerado "saldo baixo" (o alerta só aparece abaixo do limite).
- Nome, produto ou instituição muito longos: o layout trunca ou quebra linha sem overflow.
- Endereço sem complemento: exibir "Não informado" em vez de campo vazio.
- Edição com dados inválidos (telefone, CEP): bloquear o salvamento e indicar o campo.
- Falha de rede durante leitura: mostrar estado de erro com ação de tentar novamente.
- Falha de rede durante salvamento: manter os dados anteriores, informar o erro e permitir nova tentativa.
- Dependente desvinculado enquanto a sessão está aberta: ao atualizar, o dependente deixa de aparecer, sem quebrar a tela.
- Filtro de produto sem resultados: lista vazia e resumo coerente com o filtro.
- Período invertido ou datas inválidas: impedir a aplicação do filtro e orientar o usuário.
- Escala de texto em 200%: nenhuma tela apresenta overflow.
- Grande volume de compras: a lista permanece utilizável e informa a contagem total.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: O sistema MUST autenticar o responsável e restringir todos os dados aos dependentes vinculados a ele.
- **FR-002**: A Home MUST exibir saudação com o nome do responsável e seus dados de contato (telefone principal e, quando houver, contato alternativo).
- **FR-003**: A Home MUST listar os dependentes vinculados com o saldo atual de cada um.
- **FR-004**: O responsável MUST poder selecionar um dependente e ver saldo, meta, status, instituição, ano/turma e compras recentes atualizados sem recarregar a tela inteira.
- **FR-005**: O sistema MUST classificar o dependente como "Ativo" ou "Saldo baixo" com base no limite de referência, exibindo o estado por texto e por elemento visual.
- **FR-006**: A Home MUST exibir as compras recentes do dependente selecionado, com produto, data, quantidade e valor.
- **FR-007**: O histórico MUST permitir selecionar um dependente específico ou "Todos os filhos".
- **FR-008**: O histórico MUST exibir um resumo de consumo com total gasto, quantidade de compras e produto favorito, coerente com os filtros aplicados.
- **FR-009**: O histórico MUST permitir filtrar por período e por produto.
- **FR-010**: O histórico MUST listar as compras da mais recente para a mais antiga, informando data, aluno, instituição, produto, quantidade e valor.
- **FR-011**: O histórico MUST informar a quantidade total de compras do resultado filtrado.
- **FR-012**: O histórico MUST ser somente leitura: nenhuma compra, recarga ou estorno pode ser criado, alterado ou removido por esta feature.
- **FR-013**: Os dados cadastrais MUST exibir dados do responsável, contato alternativo, endereço e dependentes existentes com instituição, ano/turma e status.
- **FR-014**: O responsável MUST poder editar seus dados de contato, o endereço e os dados dos dependentes existentes.
- **FR-015**: O sistema MUST NOT permitir inclusão ou remoção de dependentes nesta feature.
- **FR-016**: Toda edição MUST exibir os estados pendente, sucesso e erro, refletindo o novo valor na interface ao concluir com sucesso.
- **FR-017**: Toda tela e lista MUST exibir estados de carregamento, vazio e erro com ação de tentar novamente.
- **FR-018**: Valores MUST ser exibidos em reais (R$) e datas em português do Brasil.
- **FR-019**: A navegação inferior MUST oferecer as três áreas (Início, Dados cadastrais, Histórico de compras) e preservar o estado de cada uma ao alternar entre elas.
- **FR-020**: O sistema MUST sinalizar saldo baixo sem depender exclusivamente de cor.
- **FR-021**: O sistema MUST manter os dados anteriores e permitir nova tentativa quando uma edição falhar.
- **FR-022**: O sistema MUST impedir o salvamento de edições com dados inválidos e indicar o campo com problema.
- **FR-023**: Recarga de créditos e exportação em PDF MUST permanecer fora desta feature, mesmo que apareçam na referência visual.

### Key Entities *(include if feature involves data)*

- **Responsável**: pessoa autenticada que acompanha os dependentes; atributos: nome, telefone principal, contato alternativo (nome e telefone), data de início do vínculo, endereço.
- **Endereço**: localização do responsável; atributos: logradouro, bairro, CEP, cidade, estado, complemento.
- **Dependente (Aluno)**: estudante vinculado ao responsável; atributos: nome, instituição, ano, turma, status.
- **Vínculo responsável–dependente**: relação que define quais dependentes o responsável pode consultar.
- **Saldo**: crédito disponível do dependente; atributos: valor atual, meta e limite de referência para saldo baixo.
- **Compra**: registro de consumo do dependente; atributos: data/hora, dependente, itens, valor total.
- **Item de compra**: produto adquirido em uma compra; atributos: produto, quantidade, valor.
- **Produto**: item vendido na cantina; atributos: nome e representação visual.
- **Resumo de consumo**: agregação calculada sobre compras filtradas; atributos: total gasto, quantidade de compras, produto favorito.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Um responsável identifica o saldo do dependente selecionado em até 10 segundos após abrir a Home.
- **SC-002**: Alternar o dependente selecionado atualiza saldo, status, meta e compras recentes em até 2 segundos, sem recarregar a tela inteira.
- **SC-003**: Aplicar ou remover filtros no histórico recalcula resumo e lista em até 2 segundos.
- **SC-004**: 100% das telas e listas apresentam estados de carregamento, vazio e erro identificáveis.
- **SC-005**: Uma edição salva com sucesso reflete o novo valor na tela em até 3 segundos.
- **SC-006**: 100% dos casos de saldo baixo são identificáveis sem percepção de cor (por texto ou rótulo acessível).
- **SC-007**: A lista do histórico é sempre ordenada da compra mais recente para a mais antiga, com contagem correta em 100% dos filtros aplicados.
- **SC-008**: Um responsável nunca visualiza dados de dependentes não vinculados a ele.
- **SC-009**: Nenhuma tela apresenta overflow com escala de texto em 200%.
- **SC-010**: Alternar entre as três áreas da navegação inferior preserva o estado de cada área.
- **SC-011**: O responsável conclui a consulta de "quanto o filho gastou no período" em até 3 interações a partir da Home.

## Assumptions

- O responsável já possui conta e sessão autenticada; login e cadastro estão fora desta feature.
- O vínculo responsável–dependente já existe e é mantido fora desta feature; inclusão/remoção de dependentes é administrativa.
- O limite de referência para "saldo baixo" é definido fora desta feature e apenas consumido na exibição.
- A meta de saldo é definida fora desta feature e apenas exibida.
- Compras e saldos são gerados por outra parte do sistema; esta feature não escreve nesses dados.
- O app é mobile e a referência visual tem largura 390; o tema é claro e único nesta entrega.
- O volume de dados é compatível com as metas de tempo definidas; volumes extremos serão tratados em iteração futura.
- "Todos os filhos" no histórico considera apenas os dependentes vinculados ao responsável autenticado.
- Complemento de endereço ausente é exibido como "Não informado".
- Recarga de créditos e exportação em PDF estão explicitamente fora de escopo, apesar de aparecerem na referência visual.

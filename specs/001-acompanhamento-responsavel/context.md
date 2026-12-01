# Contexto — Feature 001: Acompanhamento do Responsável

**Feature**: `001-acompanhamento-responsavel`
**Criado**: 2026-11-30
**Status**: Insumo de especificação

## Problema

Os responsáveis pagam créditos antecipadamente, mas não têm visão do que os filhos consomem na cantina. Hoje o acompanhamento depende de perguntar ao aluno ou ao admin. Esta feature dá autonomia ao responsável para conferir saldo, consumo e dados cadastrais.

## Atores

| Ator | Papel nesta feature |
|---|---|
| Responsável | Usuário autenticado; consulta filhos, saldo, compras e dados cadastrais; edita seus dados, endereço e dependentes existentes. |
| Aluno/dependente | Vinculado ao responsável; tem saldo, meta e histórico de compras. Não interage com o app nesta feature. |
| Cantina/admin | Fora de escopo. Nenhuma escrita de venda, recarga ou estorno é feita por esta feature. |

## Jornadas

1. **Home do responsável**
   - Saudação personalizada.
   - Resumo do responsável: nome, telefone principal, desde quando é cliente.
   - Lista de filhos vinculados, cada um com saldo atual; seleção de um filho.
   - Card do filho selecionado: instituição, ano/turma, status (Ativo / Saldo baixo), saldo, meta e alerta quando o saldo está baixo.
   - Compras recentes do filho selecionado.
   - Atalho para o histórico completo e link de ajuda.

2. **Dados cadastrais**
   - Dados do responsável: nome, telefone principal, contato alternativo (nome e telefone).
   - Endereço: logradouro, bairro, CEP, cidade, estado, complemento.
   - Dependentes: nome, instituição, ano/turma, status.
   - Edição de responsável, endereço e dependentes existentes.

3. **Histórico de compras**
   - Seletor de filho, incluindo "Todos os filhos".
   - Resumo de consumo: total gasto, quantidade de compras e produto favorito.
   - Filtros por período e por produto.
   - Lista detalhada, da compra mais recente para a mais antiga: data, aluno, instituição, produto, quantidade e valor.

## Limites de escopo

Dentro:
- Consulta de saldo, compras e dados cadastrais.
- Edição de responsável, endereço e dependentes existentes.

Fora:
- Login/cadastro.
- Recarga de créditos.
- Exportação de PDF.
- Criação, estorno ou edição de compras.
- Inclusão ou remoção de dependentes (vínculo é administrativo).
- Dark mode.
- Notificações push.

## Glossário

| Termo | Definição |
|---|---|
| Saldo | Crédito disponível do aluno para compras na cantina, em reais. |
| Meta | Valor de referência definido para o saldo do aluno; usada na barra de progresso. |
| Saldo baixo | Estado calculado quando o saldo disponível fica abaixo do limite configurado. |
| Compra | Registro de consumo do aluno na cantina, com data, itens e valor total. |
| Resumo de consumo | Agregação de total gasto, quantidade de compras e produto favorito em um período/filtro. |
| Contato alternativo | Segundo responsável/contato de emergência associado ao responsável principal. |
| Dependente | Aluno vinculado ao responsável. |

## Decisões de produto

- Histórico é **somente leitura**.
- O responsável só enxerga dados dos próprios dependentes.
- Valores em BRL; datas em pt-BR.
- Saldo baixo é sinalizado por texto **e** visual, não apenas por cor.
- Layout mobile, tema claro, derivado dos frames do Figma.

# Prompt usado em `/speckit.specify`

```text
Feature 001 — Acompanhamento do responsável (Cantina Fácil)

Contexto
O Cantina Fácil é um app para cantinas escolares. Os responsáveis pagam créditos antecipadamente e
os alunos usam esses créditos para comprar produtos na cantina. Esta feature entrega a visão do
responsável: acompanhar saldo e compras dos filhos. O vínculo responsável→aluno já existe e os
dados vêm de um backend já provisionado, com acesso em provisionamento (o responsável pelo projeto
convidará o usuário como guest com permissão de criação/edição). Referência visual: 3 frames do
Figma (arquivo Ix81tPpRazu3OGSM1YWshZ), tema claro, largura 390:
- Home do responsável: node 31-1534
- Dados cadastrais: node 31-1390
- Histórico de compras: node 31-871

Atores
- Responsável autenticado, somente leitura sobre compras e saldo.
- Aluno/dependente vinculado ao responsável.
- Cantina/admin fora desta feature (nenhuma escrita de venda ou recarga).

Jornadas
1. Home: saudação; resumo do responsável (nome, telefone, desde); filhos com saldo e seleção;
   card do filho selecionado com escola/turma, status (Ativo/Saldo baixo), saldo, meta e alerta
   de saldo baixo; compras recentes; atalho para o histórico; ajuda.
2. Dados cadastrais: dados do responsável, contato alternativo, endereço e dependentes
   (instituição, ano/turma, status). Edição de responsável/endereço/dependente.
3. Histórico: seletor de filho (inclui "Todos os filhos"); resumo de consumo (total gasto,
   quantidade de compras, produto favorito); filtros por período e produto; lista detalhada
   ordenada da mais recente para a mais antiga, com data, aluno, instituição, produto,
   quantidade e valor.

Regras
- Nenhuma compra, recarga ou estorno é criada nesta feature; histórico é somente leitura.
- Recarga de créditos e exportação de PDF ficam fora desta feature.
- Dados sempre filtrados pelo responsável autenticado.
- Valores em BRL e datas em pt-BR; estados de carregamento, vazio e erro em todas as listas.
- Componentes visuais reutilizáveis e desacoplados.

Critérios de aceite
1. O responsável vê seus dados e a lista de filhos vinculados com saldo atual.
2. Selecionar um filho atualiza saldo, status, meta e compras recentes sem recarregar a tela.
3. Saldo baixo é sinalizado de forma textual e visual (não só por cor).
4. Dados cadastrais exibem responsável, contato alternativo, endereço e dependentes.
5. Salvar uma edição mostra estado pendente/sucesso/erro e reflete o novo valor na tela.
6. Histórico permite filtrar por filho, período e produto, e recalcula o resumo.
7. Lista do histórico é ordenada por data decrescente e informa a contagem.
8. Todas as telas têm loading, vazio e erro; navegação inferior preserva estado entre abas.
9. Nenhuma tela acessa o backend diretamente; tudo passa por providers/repositórios.

Fora de escopo
Login/cadastro, recarga de créditos, exportação PDF, criação de compras, inclusão/remoção de
dependentes, dark mode, notificações push.
```

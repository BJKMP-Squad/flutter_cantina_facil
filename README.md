# Cantina Fácil — Mobile (`flutter_cantina_facil`)

Aplicativo mobile desenvolvido em **Flutter** pela equipe **BJKMP – Squad** (**BJKMP Dev**) para o Projeto Integrador (PI) e para a disciplina de **LDDM (5º Semestre)** do curso de **Desenvolvimento de Sistemas Multiplataforma** da **Fatec Araras**.

<p align="center">
  <img src="https://ik.imagekit.io/wvjuanedn/Sem%20t%C3%ADtulo.jpg" width="420" alt="Banner da Cantina Fácil">
</p>

## Sobre o Projeto

Inspirada na operação real da **Happy Delícias** em cantinas escolares, a **Cantina Fácil** nasce para resolver gargalos do dia a dia como o controle manual de créditos dos alunos, a dificuldade de acompanhar o consumo e a troca constante de mensagens avulsas com responsáveis.

A solução reúne em uma única plataforma o acompanhamento para responsáveis e a operação de cantina:
- **PDV (Ponto de Venda):** localização do aluno, seleção de produtos, registro de vendas e desconto no saldo pré-pago.
- **Gestão por Unidade:** alternância entre unidades exibindo apenas os produtos vinculados à unidade selecionada.
- **Acompanhamento do Responsável:** consulta de saldo restante, histórico de compras e acompanhamento de gastos.

## Valores da Aplicação

- **Transparência:** controle claro de créditos, saldos e histórico de consumo.
- **Praticidade:** gestão financeira e operacional simplificada no dia a dia.
- **Segurança:** proteção de dados e confiabilidade nas movimentações.
- **Comunicação eficiente:** troca ágil de informações entre cantina e responsáveis.
- **Agilidade:** consulta rápida de saldo e atendimento mais rápido na operação.
- **Confiabilidade:** redução de falhas comuns em controles manuais.
- **Organização:** padronização dos processos administrativos e de vendas.
- **Usabilidade:** interface simples e acessível para diferentes perfis.
- **Modernização:** digitalização da rotina de cantinas escolares.

## Arquitetura e Fluxo de Dados

O aplicativo Flutter comunica-se diretamente com o **Supabase** (Supabase Auth, Data API via PostgREST e PostgreSQL com **Row Level Security — RLS**), sem necessidade de um servidor de API próprio dedicado:

1. O usuário faz login pelo **Supabase Auth**, que valida as credenciais e emite um **token JWT**.
2. O aplicativo envia requisições REST com o token JWT para a **Data API do Supabase (PostgREST)** (`https://hlsbvsznkbscldncafwr.supabase.co/rest/v1/`).
3. O **PostgreSQL** aplica as políticas de **RLS** conforme as permissões do usuário e executa a operação.
4. O resultado retorna pela **API REST** para atualizar o estado (**Riverpod**) e a navegação (**go_router**) no app Flutter.

### Estrutura das Tabelas no PostgreSQL
- **Organização e Unidades:** `organizacao`, `unidade`, `membros_organizacao`, `membro_unidade`
- **Perfis, Alunos e Responsáveis:** `cantina_profiles`, `aluno`, `aluno_unidade`, `responsavel_aluno`
- **Carteira Digital:** `carteira`, `movimentacao_carteira`, `transferencia_carteira`
- **Catálogo, Estoque e Vendas:** `produto`, `estoque`, `venda`, `itens_venda`, `pagamento_venda`

## Tecnologias Utilizadas

### Linguagens
- Dart (`SDK ^3.14.0`)
- Java
- SQL

### Frameworks, Backend e Banco de Dados
- Flutter (`flutter_riverpod`, `riverpod_annotation`, `riverpod_generator`, `build_runner`, `go_router`, `supabase_flutter`, `supabase_auth_ui`, `google_fonts`, `url_launcher`, `flutter_launcher_icons`)
- Supabase (Supabase Auth, Data API / PostgREST, PostgreSQL Functions / RPC, Triggers e Procedures)
- PostgreSQL (com Row Level Security — RLS)

### Ferramentas de Desenvolvimento e Apoio
- Git e GitHub
- Visual Studio Code e Android Studio
- OpenAPI e OpenCode
- Figma
- Claude e Gemini

## Como Executar Localmente

1. **Instale as dependências:**
   ```bash
   flutter pub get
Gere os arquivos do Riverpod (se necessário):

Bash
dart run build_runner build --delete-conflicting-outputs
Configure o Supabase:
Informe a URL do projeto (https://hlsbvsznkbscldncafwr.supabase.co) e a chave pública (anon key) no arquivo de configuração do app (nunca versione chaves secretas ou credenciais privadas).

Execute o aplicativo:

Bash
flutter run


## 👭 Nossa Equipe

Um grupo unido por um propósito: **transformar conhecimento em impacto**.  

<table align="center" style="border-collapse: collapse;">
  <tr>
    <td align="center" style="border: none; padding: 10px;">
      <a href="https://github.com/brunorod07">
        <img src="https://github.com/brunorod07.png" width="100" style="border-radius:50%"><br>
        <b>Bruno E. Rodrigues</b><br>
        <b>Desenvolvedor</b><br>
      </a>
    </td>
    <td align="center" style="border: none; padding: 10px;">
      <a href="https://github.com/jmcardoso18">
        <img src="https://github.com/jmcardoso18.png" width="100" style="border-radius:50%"><br>
        <b>Jamila M. Cardoso</b><br>
        <b>PO - Backend</b><br>
      </a>
    </td>    
    <td align="center" style="border: none; padding: 10px;">
      <a href="https://github.com/KaSantos0100">
        <img src="https://github.com/KaSantos0100.png" width="100" style="border-radius:50%"><br>
        <b>Karina O. Santos</b><br>
        <b>Desenvolvedora</b><br>
      </a>
    </td>
    <td align="center" style="border: none; padding: 10px;">
      <a href="https://github.com/mobmaz">
        <img src="https://github.com/mobmaz.png" width="100" style="border-radius:50%"><br>
        <b>Marcos R. Zambom</b><br>
        <b>Pesquisa Tecnológica</b><br>
      </a>
    </td>
    <td align="center" style="border: none; padding: 10px;">
      <a href="https://github.com/PatrickFranzini">
        <img src="https://github.com/PatrickFranzini.png" width="100" style="border-radius:50%"><br>
        <b>Patrik E. Beck F.</b><br>
        <b>Documentação</b><br>
      </a>
    </td>
  </tr>
</table>

---

<p align="center"> Desenvolvido por BJKMP-Squad - Este é um projeto com fins educacionais </p>

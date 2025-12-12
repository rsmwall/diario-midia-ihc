# Diário de Mídia (Projeto de IHC)

Bem-vindo ao Diário de Mídia, uma aplicação web desenvolvida como projeto final para a disciplina de Interação Humano-Computador.

O objetivo deste sistema é ajudar usuários a organizar filmes e séries que já assistiram ou desejam assistir, resolvendo o problema comum de esquecimento e desorganização no consumo de mídia.

## Funcionalidades Principais

- Busca Inteligente: Pesquise filmes e séries integrados diretamente com a API do TMDb.

- Diário Pessoal: Salve itens em duas listas: "Quero Ver" e "Histórico / Já Assistidos".

- Avaliação: Dê notas (1 a 5 estrelas) e adicione comentários pessoais aos itens assistidos.

- Detalhes Imersivos: Veja sinopses, capas, datas de lançamento e imagens de fundo de cada obra.

- Autenticação: Cada usuário tem seu próprio diário privado (Login/Cadastro).

## Tecnologias Utilizadas

- Linguagem: Ruby

- Framework: Ruby on Rails

- Banco de Dados: SQLite (Padrão do Rails para desenvolvimento)

- API Externa: The Movie Database (TMDb)

- Bibliotecas Principais:

- ``devise`` (Autenticação)

- ``httparty`` (Requisições HTTP para a API)

- ``dotenv-rails`` (Gerenciamento de variáveis de ambiente)

## Pré-requisitos

Antes de começar, certifique-se de ter instalado em sua máquina:

- Ruby (versão 3.0 ou superior)

- Rails (versão 8.0 ou superior)

- Bundler

- Git

## Configuração e Instalação

Siga este passo a passo para rodar o projeto localmente:

1. Clonar o Repositório

    ```bash
    git clone https://github.com/rsmwall/diario-midia-ihc.git
    cd diario-midia
    ```

2. Configurar a Chave da API (Importante!)

    Este projeto utiliza a API do TMDb. Você precisa de uma chave de API válida.

    1. Crie uma conta em [TMDB](https://themoviedb.org).

    2. Solicite uma chave de API (em Configurações -> API).

    3. No projeto, crie um arquivo chamado ``.env`` na raiz (baseado no exemplo, se houver).

    4. Adicione sua chave no arquivo ``.env``:

    ```text
    TMDB_API_KEY=sua_chave_da_api_aqui
    ```

3. Instalar Dependências

    Instale as gems do Ruby:

    ```bash
    bundle install
    ```

4. Configurar o Banco de Dados

    Crie e migre o banco de dados:

    ```bash
    rails db:create
    rails db:migrate
    ```

    _(Opcional) Se quiser começar com o banco limpo a qualquer momento:_

    ```bash
    rails db:migrate:reset
    ```

## Como Rodar

Com tudo configurado, inicie o servidor local:

```bash
rails server
```

Acesse a aplicação em seu navegador no endereço:
**http://localhost:3000**

## Como Usar

1. Crie uma conta: Clique em "Criar Conta" na barra superior.

2. Pesquise: Na tela inicial, digite o nome de um filme ou série (ex: "Interestelar").

3. Adicione: Escolha o resultado correto e clique em "Adicionar".

4. Organize: Defina se você "Quer Ver" ou se "Já Consumiu". Se já viu, dê sua nota!

5. Gerencie: Vá em "Meu Diário" para ver suas listas, mover itens para o histórico ou ver suas estatísticas.

## Autores

Projeto desenvolvido por **Rafael Silva, Leonardo Vitório e Sara Vieira** para a disciplina de IHC do Prof. Fernando Santana.
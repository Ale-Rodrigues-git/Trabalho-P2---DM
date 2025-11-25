# Visão Geral do Projeto

Este é um aplicativo Flutter que funciona como um catálogo de hospedagens, permitindo aos usuários visualizar opções, ver detalhes e salvar suas reservas em um banco de dados local.

## Funcionalidades

*   **Catálogo de Hospedagens:** Exibe uma lista de hospedagens obtidas da API Pexels.
*   **Detalhes da Hospedagem:** Mostra informações detalhadas, incluindo imagem, descrição e preço.
*   **Reservas Locais:** Os usuários podem salvar suas hospedagens favoritas, e essas reservas são armazenadas em um banco de dados SQLite local no dispositivo.
*   **Visualização de Reservas:** Uma tela dedicada exibe todas as reservas salvas pelo usuário.

## Estrutura do Projeto

*   **`lib/`**: Diretório principal do código-fonte.
    *   **`main.dart`**: Ponto de entrada do aplicativo e configuração do tema.
    *   **`modelos/`**: Classes que modelam os dados do aplicativo.
        *   `hospedagem.dart`: Define a estrutura de dados de uma hospedagem.
    *   **`servicos/`**: Lógica de negócios e comunicação com serviços externos.
        *   `api_service.dart`: Serviço para buscar os dados da API Pexels.
        *   `database_service.dart`: Serviço que gerencia a inicialização e conexão com o banco de dados SQLite.
    *   **`dao/`**: Data Access Objects (DAO) para isolar a lógica de acesso ao banco de dados.
        *   `reserva_dao.dart`: Contém os métodos para salvar e buscar reservas no banco de dados.
    *   **`telas/`**: As diferentes telas do aplicativo.
        *   `catalogo_tela.dart`: Tela principal que exibe o catálogo de hospedagens.
        *   `detalhes_tela.dart`: Tela que exibe os detalhes de uma hospedagem selecionada.
        *   `reservas_tela.dart`: Tela que lista todas as reservas salvas localmente.

## Dependências

*   **`http`**: Para realizar requisições HTTP à API Pexels.
*   **`sqflite`**: Para o banco de dados local SQLite.
*   **`path`**: Para manipulação de caminhos de arquivos do sistema, usado pelo `sqflite`.

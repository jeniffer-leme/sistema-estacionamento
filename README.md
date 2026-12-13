# 🚗 Sistema de Estacionamento
 
Sistema web de gerenciamento de estacionamento, desenvolvido em **Java (Servlet/JSP)** com **MySQL**, como trabalho prático da disciplina de **Desenvolvimento de Sistemas Web 1 (DSW1)**.
 
O sistema controla clientes, veículos, vagas e a entrada e saída de veículos, com login por perfil de acesso e atualização automática do status das vagas.
 
![Java](https://img.shields.io/badge/Java-24-orange?logo=openjdk&logoColor=white)
![Jakarta EE](https://img.shields.io/badge/Jakarta%20EE-10%20(Servlet%206)-blue)
![Tomcat](https://img.shields.io/badge/Tomcat-10%2B-yellow?logo=apachetomcat&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8-4479A1?logo=mysql&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-green)
 
---
 
## 📑 Sumário

 - [Telas](#-telas)
- [Funcionalidades](#-funcionalidades)
- [Perfis de acesso](#-perfis-de-acesso)
- [Regras de negócio](#-regras-de-negócio)
- [Tecnologias](#-tecnologias)
- [Arquitetura](#-arquitetura)
- [Modelo de dados](#-modelo-de-dados)
- [Como executar](#-como-executar)
- [Primeiro acesso](#-primeiro-acesso)
- [Rotas principais](#-rotas-principais)
- [API REST](#-api-rest)
- [Segurança](#-segurança)
- [Autora](#-autora)
- [Licença](#-licença)
 
---

## 📸 Telas

| Criar conta | ID do cadastro|
|---|---|
| <img src="imagens-telas/tela-cadastro.png" alt="Tela de criar conta" width="500"> | <img src="imagens-telas/tela-id.png" alt="Tela do ID" width="500"> |

| Login | Principal |
|---|---|
| <img src="imagens-telas/tela-login.png" alt="Tela de login" width="500"> | <img src="imagens-telas/tela-principal.png" alt="Tela Principal" width="500"> |

| Cadastro Tipo Usuário | Tipo Usuário |
|---|---|
| <img src="imagens-telas/cadastros/cadastro-tipoUsuario.png" alt="Tela de cadastro do Tipo Usuário" width="500"> | <img src="imagens-telas/tabelas/tela-tipoUsuario.png" alt="Tela Tipo Usuário" width="500"> |

| Cadastro Usuário | Usuário |
|---|---|
| <img src="imagens-telas/cadastros/cadastro-usuario.png" alt="Tela de cadastro do Usuario" width="500"> | <img src="imagens-telas/tabelas/tela-usuario.png" alt="Tela Usuarios" width="500"> |

| Cadastro Vaga | Vagas |
|---|---|
| <img src="imagens-telas/cadastros/cadastro-vaga.png" alt="Tela de cadastro de Vagas" width="500"> | <img src="imagens-telas/tabelas/tela-vagas.png" alt="Tela Vagas" width="500"> |

| Cadastro Cliente | Clientes |
|---|---|
| <img src="imagens-telas/cadastros/cadastro-cliente.png" alt="Tela de cadastro do cliente" width="500"> | <img src="imagens-telas/tabelas/tela-clientes.png" alt="Tela Clientes" width="500"> |

| Cadastro Veículo | Veículo |
|---|---|
| <img src="imagens-telas/cadastros/cadastro-veiculo.png" alt="Tela de cadastro do Veiculo" width="500"> | <img src="imagens-telas/tabelas/tela-veiculos.png" alt="Tela Veiculos" width="500"> |

| Cadastro Movimentação | Movimentação |
|---|---|
| <img src="imagens-telas/cadastros/cadastro-movimentacao.png" alt="Tela de cadastro do Movimentação" width="500"> | <img src="imagens-telas/tabelas/tela-movimentacao.png" alt="Tela Movimentações" width="500"> |



---
 
## ✨ Funcionalidades
 
- **Login** por ID e senha, com sessão e controle de acesso por módulo.
- **Cadastro público** ("Criar conta"): a pessoa se cadastra sozinha e recebe o ID gerado. O acesso é liberado depois por um administrador.
- **Módulo Administrativo:** CRUD de usuários, tipos de usuário (perfis) e vagas.
- **Módulo Atendimento:** CRUD de clientes e veículos.
- **Módulo Operação:** registro de entradas e saídas de veículos (movimentações), com valor cobrado.
- **Status das vagas automático:** a vaga muda para ocupada ou livre conforme a movimentação.
- **Tratamento de erros:** mensagens amigáveis para dados repetidos, chaves estrangeiras inexistentes e acesso negado.
- **Log de exceções** em arquivo XML (`exception-log-track.xml`).
- **API REST** em JSON para tipos de usuário.
 
---
 
## 🔐 Perfis de acesso
 
O acesso é controlado pelo **tipo de usuário**, que liga ou desliga três módulos:
 
| Módulo | Telas | Pasta protegida |
|---|---|---|
| **Administrativo** | Usuários, Tipos de usuário, Vagas | `/home/app/adm/*` |
| **Atendimento** | Clientes, Veículos | `/home/app/atendimento/*` |
| **Operação** | Movimentações | `/home/app/operacao/*` |
 
Cada módulo é protegido por um filtro (`FiltroAdm`, `FiltroAtendimento`, `FiltroOperacao`). Um filtro geral (`FiltroApp`) exige login para tudo em `/home/app/*`. Quem tenta abrir um módulo sem permissão recebe a página de erro com status 403.
 
Quem se cadastra pela tela pública entra com o tipo **"Sem acesso"** (nenhum módulo liberado). O administrador troca o tipo na tela de Usuários para liberar.
 
---
 
## 📋 Regras de negócio
 
**Vagas** têm status `LIVRE`, `OCUPADA` ou `MANUTENCAO` e tipo `CARRO`, `MOTO`, `CAMINHAO` ou `PCD`.
 
**Movimentações** atualizam o status da vaga ao serem salvas:
 
| Situação | Efeito na vaga |
|---|---|
| Movimentação **sem** data de saída | A vaga vira `OCUPADA` |
| Movimentação **com** data de saída | A vaga volta a `LIVRE` (só se estava `OCUPADA`) |
| Vaga em `MANUTENCAO` | Nunca é alterada pela saída de um veículo |
| Troca de vaga ao editar | A vaga antiga é liberada e a nova é ocupada |
| Vaga que não está `LIVRE` | Não aceita nova entrada sem saída |
 
Outras regras:
- A data de saída não pode ser anterior à data de entrada.
- Data de saída e valor são opcionais (o veículo ainda pode estar no pátio).
- Placa, CPF, número da vaga e email de usuário são únicos.
 
---
 
## 🛠 Tecnologias
 
| Camada | Tecnologia |
|---|---|
| Linguagem | Java 24 |
| Web | Jakarta Servlet 6 / JSP (Jakarta EE 10) |
| Servidor | Apache Tomcat 10+ |
| Banco de dados | MySQL 8 (Connector/J 9.4.0) |
| JSON | Gson 2.13.2 |
| Front-end | HTML, CSS e JavaScript puros |
| IDE / build | NetBeans (projeto Ant) |
 
---
 
## 🧱 Arquitetura
 
Projeto em camadas, seguindo o padrão **MVC** com um **Front Controller**:
 
```
sistema-estacionamento/
├── banco_dados/
│   └── sistema_estacionamento.sql      # Script de criação do banco
└── SistemaEstacionamento/
    ├── src/java/
    │   ├── controller/                 # FrontController, filtros, API REST, validações
    │   ├── model/                      # Beans (Usuario, Vaga...) e DAOs
    │   └── framework/
    │       ├── config/                 # AppConfig + app-config.xml
    │       ├── dao/                    # DataAccessObject, DataBaseConnections
    │       ├── log/                    # ExceptionLogTrack
    │       └── util/                   # Hash (SHA-256)
    └── web/
        ├── css/                        # Estilos por módulo
        ├── img/
        ├── home/
        │   ├── login.jsp, cadastro.jsp, erro.jsp
        │   └── app/                    # Área logada
        │       ├── menu.jsp, modulos.jsp
        │       ├── adm/                # usuario, tipousuario, vaga
        │       ├── atendimento/        # cliente, veiculo
        │       └── operacao/           # movimentacao
        ├── META-INF/context.xml        # Contexto: /estacionamento
        └── WEB-INF/web.xml             # Filtros e mapeamento do servlet
```
 
**Fluxo de uma requisição:**
1. Todas as ações passam pelo `FrontController` em `/home`, e o parâmetro `task` indica o que fazer (`login`, `cadastro`, `usuario`, `vaga`, `movimentacao`...).
2. Os JSPs da área logada passam pelos filtros de acesso antes de abrir.
3. O controller valida os dados, monta o bean do modelo e chama o DAO correspondente.
4. O DAO acessa o MySQL com `PreparedStatement`.
5. Erros conhecidos do MySQL (duplicidade, chave estrangeira) são traduzidos pela classe `Erros`.
 
---
 
## 🗄 Modelo de dados
 
```mermaid
erDiagram
    TIPO_USUARIO ||--o{ USUARIO : "define o perfil de"
    CLIENTE ||--o{ VEICULO : possui
    VEICULO ||--o{ MOVIMENTACAO : "entra e sai"
    VAGA ||--o{ MOVIMENTACAO : "é ocupada em"
    USUARIO ||--o{ MOVIMENTACAO : registra
 
    TIPO_USUARIO {
        int id PK
        string nome
        char modulo_administrativo
        char modulo_atendimento
        char modulo_operacao
    }
    USUARIO {
        int id PK
        string nome
        string email UK
        string senha
        int id_tipo_usuario FK
    }
    CLIENTE {
        int id PK
        string nome
        string cpf UK
        string telefone
        string email
    }
    VEICULO {
        int id PK
        string placa UK
        string modelo
        string cor
        enum tipo
        int cliente_id FK
    }
    VAGA {
        int id PK
        string numero UK
        string setor
        enum tipo
        enum status
    }
    MOVIMENTACAO {
        int id PK
        int veiculo_id FK
        int vaga_id FK
        int usuario_id FK
        datetime data_entrada
        datetime data_saida
        decimal valor
    }
```
 
---
 
## 🚀 Como executar
 
### Pré-requisitos
 
- [JDK 24](https://jdk.java.net/24/)
- [Apache Tomcat 10 ou superior](https://tomcat.apache.org/) (precisa ser Jakarta, ou seja, `jakarta.servlet`)
- [MySQL 8](https://dev.mysql.com/downloads/)
- [NetBeans](https://netbeans.apache.org/) com suporte a Java Web
- [Gson 2.13.2](https://central.sonatype.com/artifact/com.google.code.gson/gson/2.13.2) (arquivo `.jar`)
- [MySQL Connector/J](https://dev.mysql.com/downloads/connector/j/) (arquivo `.jar`)
 
### 1. Clonar o repositório
 
```bash
git clone https://github.com/jeniffer-leme/sistema-estacionamento.git
```
 
### 2. Criar o banco de dados
 
Abra o script `banco_dados/sistema_estacionamento.sql` no MySQL Workbench e execute. Ele cria o banco `sistema_estacionamento`, as tabelas e os dados iniciais.
 
> ⚠️ O script começa com `DROP DATABASE sistema_estacionamento;`, então ele **apaga o banco anterior**. Não rode em um banco que tenha dados que você quer manter.
 
### 3. Configurar a conexão
 
Edite `SistemaEstacionamento/src/java/framework/config/app-config.xml`:
 
```xml
<config>
    <settings verbose="true"/>
    <database url="jdbc:mysql://localhost:3306/sistema_estacionamento" user="root" password="root"/>
</config>
```
 
Troque `user` e `password` pelos do seu MySQL. Com `verbose="true"`, o sistema imprime no console cada comando SQL executado; use `false` para desligar.
 
### 4. Configurar as bibliotecas
 
- Copie o `mysql-connector-j-9.4.0.jar` para a pasta `lib` do Tomcat.
- No NetBeans, clique com o botão direito em **Libraries → Add JAR/Folder** e adicione o `gson-2.13.2.jar`. O projeto aponta para um caminho local da autora, então esse passo é necessário na sua máquina.
 
### 5. Executar
 
1. Abra a pasta `SistemaEstacionamento` como projeto no NetBeans.
2. Configure o servidor Tomcat em **Services → Servers**.
3. Clique em **Run** (F6).
4. Acesse: **http://localhost:8080/estacionamento/**
 
---
 
## 🔑 Primeiro acesso
 
O script cria dois tipos de usuário e um administrador:
 
| Tipo | Módulos |
|---|---|
| `1` Sem acesso | nenhum |
| `2` Administrador | Administrativo, Atendimento e Operação |
 
Use este trecho no final do script para criar o administrador (ID **1**, senha **admin123**):
 
```sql
INSERT INTO tipo_usuario VALUES (1, 'Sem acesso', 'N', 'N', 'N');
INSERT INTO tipo_usuario VALUES (2, 'Administrador', 'S', 'S', 'S');
 
INSERT INTO usuario (id, nome, email, senha, id_tipo_usuario)
VALUES (1, 'Admin', 'admin@email.com', SHA2(CONCAT('1', 'admin123'), 256), 2);
 
ALTER TABLE usuario AUTO_INCREMENT = 2;
```
 
Na tela de login:
- **ID:** `1`
- **Senha:** `admin123`
 
> 🔒 Troque essa senha ao colocar o sistema em uso real.
 
O tipo `1` ("Sem acesso") é usado pelo cadastro público (constante `TIPO_USUARIO_CADASTRO` no `FrontController`), e por isso precisa existir no banco.
 
---
 
## 🧭 Rotas principais
 
Base: `http://localhost:8080/estacionamento`
 
| Rota | Descrição |
|---|---|
| `/home?task=login` | Tela de login |
| `/home?task=cadastro` | Tela de criar conta |
| `/home?task=logout` | Encerra a sessão |
| `/home/app/menu.jsp` | Menu principal (exige login) |
| `/home/app/adm/*.jsp` | Usuários, tipos de usuário e vagas |
| `/home/app/atendimento/*.jsp` | Clientes e veículos |
| `/home/app/operacao/movimentacao.jsp` | Movimentações |
 
---
 
## 🌐 API REST
 
Os tipos de usuário também estão disponíveis em JSON, em `/api/tipousuario`:
 
| Método | Rota | Ação |
|---|---|---|
| `GET` | `/api/tipousuario` | Lista todos os tipos |
| `GET` | `/api/tipousuario/{id}` | Busca um tipo pelo id |
| `POST` | `/api/tipousuario` | Cria um tipo |
| `PUT` | `/api/tipousuario/{id}` | Atualiza um tipo |
| `DELETE` | `/api/tipousuario/{id}` | Exclui um tipo |
 
Exemplo:
 
```bash
curl http://localhost:8080/estacionamento/api/tipousuario
```
 
---
 
## 🛡 Segurança
 
- **Senhas** são guardadas como hash **SHA-256 de (id + senha)**, nunca em texto puro.
- **Controle de acesso** por filtros em cada módulo; sem login, o acesso é redirecionado.
- **SQL seguro:** todos os acessos ao banco usam `PreparedStatement`, o que evita SQL Injection.
- **Cadastro público sem privilégios:** quem se cadastra sozinho não recebe nenhum módulo até um administrador liberar.
- **Saída HTML escapada** nas telas de cadastro, contra XSS.
 
---
 
## 👩‍💻 Autora
 
Desenvolvido por **Jeniffer Leme** como trabalho prático de DSW1.
 
---
 
## 📄 Licença
 
Distribuído sob a licença **MIT**. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.
 

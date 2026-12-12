<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Menu</title>
        <link rel="stylesheet" href="<%= request.getContextPath() %>/css/menu.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    <body>

        <%@include file="/home/app/modulos.jsp"%>

        <%
            String primeiroNome = nomeUsuarioSessao.contains(" ")
                    ? nomeUsuarioSessao.substring(nomeUsuarioSessao.indexOf(" ") + 1)
                    : nomeUsuarioSessao;
        %>

        <div class="pagina">

            <div class="boas-vindas">
                <h1>Olá, <%= primeiroNome %></h1>
                <p>Escolha uma opção para começar.</p>
            </div>

            <% if( ehAdministrador || ehAtendimento || ehOperacao ) { %>
                <div class="atalhos">

                    <% if( ehAdministrador ) { %>

                        <a class="atalho azul" href="<%= menuCtx %>/home/app/adm/tipousuario.jsp">
                            <span class="icone">T</span>
                            <strong>Tipos Usuários</strong>
                            <span class="desc">Perfis e módulos de acesso</span>
                        </a>

                        <a class="atalho verde" href="<%= menuCtx %>/home/app/adm/usuario.jsp">
                            <span class="icone">U</span>
                            <strong>Usuários</strong>
                            <span class="desc">Quem pode entrar no sistema</span>
                        </a>

                        <a class="atalho asfalto" href="<%= menuCtx %>/home/app/adm/vaga.jsp">
                            <span class="icone">V</span>
                            <strong>Vagas</strong>
                            <span class="desc">Setores, tipos e status</span>
                        </a>

                    <% } %>

                    <% if( ehAtendimento ) { %>

                        <a class="atalho roxo" href="<%= menuCtx %>/home/app/atendimento/cliente.jsp">
                            <span class="icone">C</span>
                            <strong>Clientes</strong>
                            <span class="desc">Cadastro e contato</span>
                        </a>
                            
                        <a class="atalho laranja" href="<%= menuCtx %>/home/app/atendimento/veiculo.jsp">
                            <span class="icone">V</span>
                            <strong>Veículos</strong>
                            <span class="desc">Placas e donos</span>
                        </a>

                    <% } %>
                    
                    <% if( ehOperacao ) { %>
                        <a class="atalho rosa" href="<%= menuCtx %>/home/app/operacao/movimentacao.jsp">
                            <span class="icone">M</span>
                            <strong>Movimentações</strong>
                            <span class="desc">Entradas e saídas de veículos</span>
                        </a>
                    <% } %>

                </div>
            <% } else { %>
                <p class="sem-modulo">Nenhum módulo disponível para o seu perfil.</p>
            <% } %>

        </div>

    </body>
</html>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Usuario" %>
<%@page import="model.UsuarioDAO" %>
<%!
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
%>

<%
    String action = "new";
    Usuario us = null;
    String id = request.getParameter("id");
    if (id != null) {
        us = new UsuarioDAO().getUnique(Integer.parseInt(id));
        if (us != null) action = "update";
    }
    boolean editando = (us != null);    
%>

<!DOCTYPE html>
<html lang="pt-BR">
    
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Cadastro Usuário</title>
        <link rel="stylesheet" href="<%= request.getContextPath() %>/css/adm/usuario.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    
    <body>

        <%@include file="/home/app/modulos.jsp"%>

        <div class="pagina estreita">
            <div class="card">

                <div class="card-topo">
                    <div>
                        <h1><%= editando ? "Editar usuário" : "Novo usuário" %></h1>
                        <p class="sub">Dados de acesso da pessoa ao sistema.</p>
                    </div>
                </div>

                <div class="card-corpo">
                    <form action="<%= request.getContextPath() %>/home?task=usuario&action=<%= action %>" method="post">

                        <div class="input-group">
                            <label for="id">Id</label>
                            <input type="text" pattern="[0-9]*" id="id" name="id" placeholder="Somente números" value="<%= editando ? us.getId() : "" %>" required <%= editando ? "readonly" : "" %>>
                            <p class="dica"><%= editando ? "O Id não pode ser alterado." : "É com ele que a pessoa entra no sistema." %></p>
                        </div>

                        <div class="input-group">
                            <label for="nome">Nome</label>
                            <input type="text" id="nome" name="nome"placeholder="Nome completo" value="<%= editando ? esc(us.getNome()) : "" %>">
                        </div>
                        
                        <div class="input-group">
                            <label for="email">Email</label>
                            <input type="text" id="email" name="email" inputmode="email" placeholder="nome@exemplo.com" pattern="[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}" title="Digite um email válido, como nome@exemplo.com" value="<%= editando ? esc(us.getEmail()) : "" %>">
                        </div>

                        

                        <div class="input-group">
                            <label for="senha">Senha</label>
                            <div class="senha-campo">
                                <input type="password" id="senha" name="senha" placeholder="Digite a senha" value="<%= editando ? esc(us.getSenha()) : "" %>" required>
                                <button type="button" class="btn-ver" id="btnVer">Mostrar</button>
                            </div>
                        </div>

                        <div class="input-group">
                            <label for="tipo_usuario_id">Tipo Usuário Id</label>
                            <input type="text" pattern="[0-9]*" inputmode="numeric" id="tipo_usuario_id" name="tipo_usuario_id" placeholder="Id do tipo de usuário" value="<%= editando ? us.getTipoUsuarioId() : "" %>" required>
                            <p class="dica">Use o Id de um tipo já cadastrado em Tipos Usuário.</p>
                        </div>

                        <div class="acoes-form">
                            <button type="submit" class="btn btn-submit">Salvar</button>
                            <a href="<%= request.getContextPath() %>/home/app/adm/usuario.jsp" class="btn btn-claro">Cancelar</a>
                        </div>

                    </form>
                </div>

            </div>
        </div>
                        
        <script>
            var campo = document.getElementById("senha");
            var botao = document.getElementById("btnVer");

            botao.addEventListener("click", function () {
                var oculta = campo.type === "password";
                campo.type = oculta ? "text" : "password";
                botao.textContent = oculta ? "Ocultar" : "Mostrar";
            });
        </script>

    </body>
</html>
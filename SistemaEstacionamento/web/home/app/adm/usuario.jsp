<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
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
    ArrayList<Usuario> lista = new UsuarioDAO().getAll();
    String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="pt-BR">
    
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Usuários</title>
        <link rel="stylesheet" href="<%= ctx %>/css/comum.css">
        <link rel="stylesheet" href="<%= ctx %>/css/adm/usuario.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    
    <body>

        <%@include file="/home/app/modulos.jsp"%>

        <div class="pagina">
            <div class="card">

                <div class="card-topo">
                    <div>
                        <h1>Usuários</h1>
                        <p class="sub"><%= lista.size() %> <%= lista.size() == 1 ? "usuário cadastrado" : "usuários cadastrados" %></p>
                    </div>
                    <a href="<%= ctx %>/home/app/adm/usuario_form.jsp" class="btn btn-amarelo">+ Adicionar</a>
                </div>

                <div class="tabela-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Id</th>
                                <th>Nome</th>
                                <th>Email</th>
                                <th>Tipo</th>
                                <th class="col-acoes">Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (lista.isEmpty()) { %>
                                <tr>
                                    <td colspan="5" class="vazio">
                                        Nenhum usuário cadastrado.<br>
                                        Clique em <strong>+ Adicionar</strong> para criar o primeiro.
                                    </td>
                                </tr>
                            <% } %>

                            <% for (Usuario us : lista) {
                                   String ini = (us.getNome() != null && !us.getNome().isEmpty()) ? us.getNome().substring(0, 1).toUpperCase() : "?";
                            %>
                                <tr>
                                    <td><span class="id-pill"><%= us.getId() %></span></td>
                                    <td class="nome"><span class="avatar"><%= esc(ini) %></span><%= esc(us.getNome()) %></td>
                                    <td class="email"><%= esc(us.getEmail()) %></td>
                                    <td><span class="chip"><%= esc(us.getTipoUsuarioNome()) %></span></td>
                                    <td class="col-acoes">
                                        <a class="link-alterar"
                                           href="<%= ctx %>/home/app/adm/usuario_form.jsp?id=<%= us.getId() %>">Alterar</a>
                                        <a class="link-excluir"
                                           href="<%= ctx %>/home?task=usuario&action=delete&id=<%= us.getId() %>"
                                           onclick="return confirm('Deseja realmente excluir o Usuário <%= us.getId() %>?')">Excluir</a>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>

            </div>
        </div>

    </body>
</html>
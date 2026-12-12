<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="model.TipoUsuario" %>
<%@page import="model.TipoUsuarioDAO" %>

<%!
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }

    // Mostra um selo só quando o módulo está ligado
    private static String chip(String valor, String nome, String classe) {
        return "S".equals(valor)
                ? "<span class=\"chip " + classe + "\">" + nome + "</span>"
                : "";
    }
%>

<%
    ArrayList<TipoUsuario> lista = new TipoUsuarioDAO().getAll();
    String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Tipos de Usuários</title>
        <link rel="stylesheet" href="<%= ctx %>/css/comum.css">
        <link rel="stylesheet" href="<%= ctx %>/css/adm/tipousuario.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    <body>

        <%@include file="/home/app/modulos.jsp"%>

        <div class="pagina">
            <div class="card">

                <div class="card-topo">
                    <div>
                        <h1>Tipos de Usuários</h1>
                        <p class="sub"><%= lista.size() %> <%= lista.size() == 1 ? "tipo cadastrado" : "tipos cadastrados" %></p>
                    </div>
                    <a href="<%= ctx %>/home/app/adm/tipousuario_form.jsp" class="btn btn-amarelo">+ Adicionar</a>
                </div>

                <div class="tabela-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Id</th>
                                <th>Nome</th>
                                <th>Módulos com acesso</th>
                                <th class="col-acoes">Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (lista.isEmpty()) { %>
                                <tr>
                                  <td colspan="4" class="vazio">
                                    Nenhum tipo de usuário cadastrado.<br>
                                    Clique em <strong>+ Adicionar</strong> para criar o primeiro.
                                    </td>
                                </tr>
                            <% } %>

                            <% for (TipoUsuario usTp : lista) {
                                   String modulos = chip(usTp.getModuloAdministrativo(), "Administrativo", "adm")
                                                  + chip(usTp.getModuloAtendimento(), "Atendimento", "atend")
                                                  + chip(usTp.getModuloOperacao(), "Operação", "oper");
                            %>
                            
                                <tr>
                                    <td><span class="id-pill"><%= usTp.getId() %></span></td>
                                    <td class="nome"><%= esc(usTp.getNome()) %></td>
                                    <td><%= modulos.isEmpty() ? "<span class=\"sem-modulos\">Nenhum</span>" : modulos %></td>
                                    <td class="col-acoes">
                                        <a class="link-alterar"
                                           href="<%= ctx %>/home/app/adm/tipousuario_form.jsp?id=<%= usTp.getId() %>">Alterar</a>
                                        <a class="link-excluir"
                                           href="<%= ctx %>/home?task=tipousuario&action=delete&id=<%= usTp.getId() %>"
                                           onclick="return confirm('Deseja realmente excluir o Tipo Usuário <%= usTp.getId() %>?')">Excluir</a>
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
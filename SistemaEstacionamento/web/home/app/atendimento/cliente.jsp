<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="model.Cliente" %>
<%@page import="model.ClienteDAO" %>

<%!
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }

    // Mostra o dado ou um traço discreto quando está vazio
    private static String dado(String s) {
        return (s == null || s.isEmpty()) ? "<span class=\"sem-dado\">-</span>" : esc(s);
    }

    // Mostra o CPF como 000.000.000-00
    private static String formatoCpf(String s) {
        if (s == null) return "";
        String d = s.replaceAll("\\D", "");
        if (d.length() != 11) return esc(s);
        return d.substring(0, 3) + "." + d.substring(3, 6) + "." + d.substring(6, 9) + "-" + d.substring(9);
    }

    // Mostra o telefone como (00) 00000-0000
    private static String formatoTel(String s) {
        if (s == null) return "";
        String d = s.replaceAll("\\D", "");
        if (d.length() == 11) return "(" + d.substring(0, 2) + ") " + d.substring(2, 7) + "-" + d.substring(7);
        if (d.length() == 10) return "(" + d.substring(0, 2) + ") " + d.substring(2, 6) + "-" + d.substring(6);
        return esc(s);
    }
%>

<%
    ArrayList<Cliente> lista = new ClienteDAO().getAll();
    String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="pt-BR">
    
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Cliente</title>
        <link rel="stylesheet" href="<%= ctx %>/css/comum.css">
        <link rel="stylesheet" href="<%= ctx %>/css/atendimento/cliente.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    
    <body>
        
        <%@include file="/home/app/modulos.jsp"%>
        
        <div class="pagina">
            <div class="card">

                <div class="card-topo">
                    <div>
                        <h1>Clientes</h1>
                        <p class="sub"><%= lista.size() %> <%= lista.size() == 1 ? "cliente cadastrado" : "clientes cadastrados" %></p>
                    </div>
                    <a href="<%= ctx %>/home/app/atendimento/cliente_form.jsp" class="btn btn-amarelo">+ Adicionar</a>
                </div>
        
        <div class="tabela-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Id</th>
                                <th>Nome</th>
                                <th>CPF</th>
                                <th>Telefone</th>
                                <th>Email</th>
                                <th class="col-acoes">Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (lista.isEmpty()) { %>
                                <tr>
                                    <td colspan="6" class="vazio">
                                        Nenhum cliente cadastrado.<br>
                                        Clique em <strong>+ Adicionar</strong> para cadastrar o primeiro.
                                    </td>
                                </tr>
                            <% } %>

                            <% for (Cliente ct : lista) {
                                   String ini = (ct.getNome() != null && !ct.getNome().isEmpty()) ? ct.getNome().substring(0, 1).toUpperCase() : "?";
                            %>
                                <tr>
                                    <td><span class="id-pill"><%= ct.getId() %></span></td>
                                    <td class="nome"><span class="avatar"><%= esc(ini) %></span><%= esc(ct.getNome()) %></td>
                                    <td class="nowrap"><%= formatoCpf(ct.getCpf()) %></td>
                                    <td class="nowrap"><%= formatoTel(ct.getTelefone()) %></td>
                                    <td class="email"><%= dado(ct.getEmail()) %></td>
                                    <td class="col-acoes">
                                        <a class="link-alterar"
                                           href="<%= ctx %>/home/app/atendimento/cliente_form.jsp?id=<%= ct.getId() %>">Alterar</a>
                                        <a class="link-excluir"
                                           href="<%= ctx %>/home?task=cliente&action=delete&id=<%= ct.getId() %>"
                                           onclick="return confirm('Deseja realmente excluir o Cliente <%= ct.getId() %>?')">Excluir</a>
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

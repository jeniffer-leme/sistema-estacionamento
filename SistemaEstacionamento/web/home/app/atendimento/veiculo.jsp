<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="model.Veiculo" %>
<%@page import="model.VeiculoDAO" %>

<%!
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }

    // Tira o texto do CapsLock
    private static String rotulo(String s) {
        if (s == null || s.isEmpty()) return "";
        if (s.equals("CAMINHAO")) return "Caminhão";
        return s.substring(0, 1) + s.substring(1).toLowerCase();
    }
%>

<%
    ArrayList<Veiculo> lista = new VeiculoDAO().getAll();
    String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="pt-BR">
    
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Veículos</title>
        <link rel="stylesheet" href="<%= ctx %>/css/comum.css">
        <link rel="stylesheet" href="<%= ctx %>/css/atendimento/veiculo.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    
    <body>

        <%@include file="/home/app/modulos.jsp"%>
        
        <div class="pagina">
            <div class="card">
                
                <div class="card-topo">
                    <div>
                        <h1>Veículos</h1>
                        <p class="sub"><%= lista.size() %> <%= lista.size() == 1 ? "veículo cadastrado" : "veículos cadastrados" %></p>
                    </div>
                    <a href="<%= ctx %>/home/app/atendimento/veiculo_form.jsp" class="btn btn-amarelo">+ Adicionar</a>
                </div>
        
                <div class="tabela-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Placa</th>
                                <th>Modelo</th>
                                <th>Cor</th>
                                <th>Tipo</th>
                                <th>Cliente</th>
                                <th class="col-acoes">Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (lista.isEmpty()) { %>
                                <tr>
                                    <td colspan="6" class="vazio">
                                        Nenhum veículo cadastrado.<br>
                                        Clique em <strong>+ Adicionar</strong> para cadastrar o primeiro.
                                    </td>
                                </tr>
                            <% } %>

                            <% for (Veiculo ve : lista) { %>
                                <tr>
                                    <td><span class="placa-veic"><%= esc(ve.getPlaca()) %></span></td>
                                    <td class="modelo"><%= esc(ve.getModelo()) %></td>
                                    <td><%= esc(ve.getCor()) %></td>
                                    <td><span class="tipo"><%= rotulo(ve.getTipo()) %></span></td>
                                    <td><span class="chip"><%= esc(ve.getClienteNome()) %></span></td>
                                    <td class="col-acoes">
                                        <a class="link-alterar"
                                           href="<%= ctx %>/home/app/atendimento/veiculo_form.jsp?id=<%= ve.getId() %>">Alterar</a>
                                        <a class="link-excluir" href="<%= ctx %>/home?task=veiculo&action=delete&id=<%= ve.getId() %>" onclick="return confirm('Deseja realmente excluir o Veículo <%= esc(ve.getPlaca()) %>?')">Excluir</a>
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

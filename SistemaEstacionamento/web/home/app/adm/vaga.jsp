<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="model.Vaga" %>
<%@page import="model.VagaDAO" %>

<%!
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }

    // Tira o texto do CapsLock
    private static String rotulo(String s) {
        if (s == null || s.isEmpty()) return "";
        if (s.equals("MANUTENCAO")) return "Manutenção";
        if (s.equals("CAMINHAO")) return "Caminhão";
        if (s.equals("PCD")) return "PcD";
        return s.substring(0, 1) + s.substring(1).toLowerCase();
    }
%>

<%
    ArrayList<Vaga> lista = new VagaDAO().getAll();
    String ctx = request.getContextPath();

    // Contadores do resumo
    int livres = 0, ocupadas = 0, manutencao = 0;
    for (Vaga v : lista) {
        if ("LIVRE".equals(v.getStatus())) livres++;
        else if ("OCUPADA".equals(v.getStatus())) ocupadas++;
        else if ("MANUTENCAO".equals(v.getStatus())) manutencao++;
    }
%>

<!DOCTYPE html>
<html lang="pt-BR">
    
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Vagas</title>
        <link rel="stylesheet" href="<%= ctx %>/css/comum.css">
        <link rel="stylesheet" href="<%= ctx %>/css/adm/vaga.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    
    <body>

        <%@include file="/home/app/modulos.jsp"%>

        <div class="pagina">
            <div class="card asfalto">

                <div class="card-topo">
                    <div>
                        <h1>Vagas</h1>
                        <p class="sub"><%= lista.size() %> <%= lista.size() == 1 ? "vaga cadastrada" : "vagas cadastradas" %></p>
                    </div>
                    <a href="<%= ctx %>/home/app/adm/vaga_form.jsp" class="btn btn-amarelo">+ Adicionar</a>
                </div>
                
                <div class="resumo">
                    <div class="resumo-item livre"><strong><%= livres %></strong><span>Livres</span></div>
                    <div class="resumo-item ocupada"><strong><%= ocupadas %></strong><span>Ocupadas</span></div>
                    <div class="resumo-item manutencao"><strong><%= manutencao %></strong><span>Em manutenção</span></div>
                </div>

                <div class="tabela-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Número</th>
                                <th>Setor</th>
                                <th>Tipo</th>
                                <th>Status</th>
                                <th class="col-acoes">Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (lista.isEmpty()) { %>
                                <tr>
                                    <td colspan="5" class="vazio">
                                        Nenhuma vaga cadastrada. <br> 
                                        Clique em <strong>+ Adicionar</strong> para criar a primeira.
                                    </td>
                                </tr>
                            <% } %>

                             <% for (Vaga vg : lista) {
                                   String st = vg.getStatus() != null ? vg.getStatus().toLowerCase() : "";
                            %>
                                <tr>
                                    <td><span class="placa-vaga"><%= esc(vg.getNumero()) %></span></td>
                                    <td><%= esc(vg.getSetor()) %></td>
                                    <td><span class="tipo"><%= rotulo(vg.getTipo()) %></span></td>
                                    <td><span class="badge st-<%= st %>"><%= rotulo(vg.getStatus()) %></span></td>
                                    <td class="col-acoes">
                                        <a class="link-alterar" href="<%= ctx %>/home/app/adm/vaga_form.jsp?id=<%= vg.getId() %>">Alterar</a>
                                        <a class="link-excluir" href="<%= ctx %>/home?task=vaga&action=delete&id=<%= vg.getId() %>"
                                           onclick="return confirm('Deseja realmente excluir a Vaga <%= esc(vg.getNumero()) %>?')">Excluir</a>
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
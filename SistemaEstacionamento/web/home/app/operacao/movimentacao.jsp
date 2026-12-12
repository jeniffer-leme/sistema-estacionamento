<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="model.Movimentacao" %>
<%@page import="model.MovimentacaoDAO" %>

<%!
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }

    // Converte 2026-11-14 12:00:00 em 14/11/2026 12:00 (funciona com Timestamp, LocalDateTime ou texto)
    private static String data(Object o) {
        if (o == null) return "";
        String s = o.toString().replace('T', ' ');
        if (s.length() < 16 || s.charAt(4) != '-') return s;
        return s.substring(8, 10) + "/" + s.substring(5, 7) + "/" + s.substring(0, 4) + " " + s.substring(11, 16);
    }

    private static String dinheiro(Object o) {
        if (o instanceof Number) {
            return String.format(new java.util.Locale("pt", "BR"), "R$ %,.2f", ((Number) o).doubleValue());
        }
        return o == null ? "" : o.toString();
    }
%>

<%
    ArrayList<Movimentacao> lista = new MovimentacaoDAO().getAll();
    String ctx = request.getContextPath();

    // Contadores do resumo
    int noPatio = 0, finalizadas = 0;
    double total = 0;
    for (Movimentacao m : lista) {
        Object saida = m.getDataSaida();
        if (saida == null) noPatio++; else finalizadas++;

        Object v = m.getValor();
        if (v instanceof Number) total += ((Number) v).doubleValue();
    }
%>

<!DOCTYPE html>
<html lang="pt-BR">
    
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Movimentações</title>
        <link rel="stylesheet" href="<%= ctx %>/css/comum.css">
        <link rel="stylesheet" href="<%= ctx %>/css/operacao/movimentacao.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    
    <body>
        
        
        <%@include file="/home/app/modulos.jsp"%>
        
        <div class="pagina">
            <div class="card">

                <div class="card-topo">
                    <div>
                        <h1>Movimentações</h1>
                        <p class="sub"><%= lista.size() %> <%= lista.size() == 1 ? "movimentação registrada" : "movimentações registradas" %></p>
                    </div>
                    <a href="<%= ctx %>/home/app/operacao/movimentacao_form.jsp" class="btn btn-amarelo">+ Adicionar</a>
                </div>
        
                <div class="resumo">
                    <div class="resumo-item patio"><strong><%= noPatio %></strong><span>No pátio</span></div>
                    <div class="resumo-item finalizada"><strong><%= finalizadas %></strong><span>Finalizadas</span></div>
                    <div class="resumo-item total"><strong><%= dinheiro(total) %></strong><span>Total recebido</span></div>
                </div>
                
                <div class="tabela-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Id</th>
                                <th>Veículo</th>
                                <th>Vaga</th>
                                <th>Atendente</th>
                                <th>Entrada</th>
                                <th>Saída</th>
                                <th>Valor</th>
                                <th class="col-acoes">Ações</th>
                            </tr>
                        </thead>
                        
                        <tbody>
                            <% if (lista.isEmpty()) { %>
                                <tr>
                                    <td colspan="8" class="vazio">
                                        Nenhuma movimentação registrada.<br>
                                        Clique em <strong>+ Adicionar</strong> para registrar a primeira entrada.
                                    </td>
                                </tr>
                            <% } %>

                            <% for (Movimentacao mv : lista) {
                                   Object saida = mv.getDataSaida();
                                   Object valor = mv.getValor();
                            %>
                            
                            <tr>
                                    <td><span class="id-pill"><%= mv.getId() %></span></td>
                                    <td><span class="chip veiculo"><%= esc(mv.getVeiculoPlaca()) %></span></td>
                                    <td><span class="chip vaga"><%= esc(mv.getVagaNumero()) %></span></td>
                                    <td><span class="chip usuario"><%= esc(mv.getUsuarioNome()) %></span></td>
                                    <td class="nowrap"><%= data(mv.getDataEntrada()) %></td>
                                    <td class="nowrap">
                                        <% if (saida == null) { %>
                                            <span class="badge patio">No pátio</span>
                                        <% } else { %>
                                            <%= data(saida) %>
                                        <% } %>
                                    </td>
                                    <td class="nowrap valor">
                                        <%= valor == null ? "<span class=\"sem-dado\">-</span>" : dinheiro(valor) %>
                                    </td>
                                    <td class="col-acoes">
                                        <a class="link-alterar" href="<%= ctx %>/home/app/operacao/movimentacao_form.jsp?id=<%= mv.getId() %>">Alterar</a>
                                        <a class="link-excluir" href="<%= ctx %>/home?task=movimentacao&action=delete&id=<%= mv.getId() %>" onclick="return confirm('Deseja realmente excluir a Movimentação <%= mv.getId() %>?')">Excluir</a>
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

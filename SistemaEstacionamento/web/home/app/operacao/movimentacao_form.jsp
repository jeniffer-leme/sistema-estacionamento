<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.time.LocalDateTime" %>
<%@page import="java.time.format.DateTimeFormatter" %>
<%@page import="model.Usuario" %>
<%@page import="model.Movimentacao" %>
<%@page import="model.MovimentacaoDAO" %>

<%!
    // Converte a data do banco para o formato do campo de data (2026-11-14T12:00)
    private static String paraInput(Object o) {
        if (o == null) return "";
        String s = o.toString().replace(' ', 'T');
        return s.length() > 16 ? s.substring(0, 16) : s;
    }
%>

<%
    String action = "new";
    Movimentacao mv = null;
    String id = request.getParameter("id");
    if (id != null) {
        mv = new MovimentacaoDAO().getUnique(Integer.parseInt(id));
        if (mv != null) action = "update";
    }
    boolean editando = (mv != null);

    // Numa movimentação nova, já sugere o usuário logado e a hora de agora
    String usuarioPadrao = "";
    if (!editando && session.getAttribute("usuario_sessao") != null) {
        usuarioPadrao = String.valueOf(((Usuario) session.getAttribute("usuario_sessao")).getId());
    }
    String agora = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm"));

    Object valor = editando ? (Object) mv.getValor() : null;
%>

<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Cadastro Movimentação</title>
        <link rel="stylesheet" href="<%= request.getContextPath() %>/css/movimentacao.css">
    </head>
    <body>
        
        <%@include file="/home/app/modulos.jsp"%>
        
        <div class="pagina estreita">
            <div class="card">

                <div class="card-topo">
                    <div>
                        <h1><%= editando ? "Editar movimentação" : "Nova movimentação" %></h1>
                        <p class="sub">Entrada e saída de um veículo no estacionamento.</p>
                    </div>
                </div>
                        
                <div class="card-corpo">
                    <form action="<%= request.getContextPath() %>/home?task=movimentacao&action=<%= action %>" method="post">

                        <div class="input-group">
                            <label for="id">Id</label>
                            <input type="text" pattern="[0-9]*" inputmode="numeric" id="id" name="id" placeholder="Somente números" value="<%= editando ? mv.getId() : "" %>" required <%= editando ? "readonly" : "" %>>
                            <p class="dica"><%= editando ? "O Id não pode ser alterado." : "Número que identifica esta movimentação." %></p>
                        </div>
                        
                         <div class="linha-tripla">
                            <div class="input-group">
                                <label for="veiculo_id">Veículo Id</label>
                                <input type="text" pattern="[0-9]*" inputmode="numeric" id="veiculo_id" name="veiculo_id" value="<%= editando ? mv.getVeiculoId() : "" %>" required>
                            </div>
                            
                            <div class="input-group">
                                <label for="vaga_id">Vaga Id</label>
                                <input type="text" pattern="[0-9]*" inputmode="numeric" id="vaga_id" name="vaga_id" value="<%= editando ? mv.getVagaId() : "" %>" required>
                            </div>
                            
                            <div class="input-group">
                                <label for="usuario_id">Usuário Id</label>
                                <input type="text" pattern="[0-9]*" inputmode="numeric" id="usuario_id" name="usuario_id" value="<%= editando ? mv.getUsuarioId() : usuarioPadrao %>" required>
                            </div>
                        </div>
                        <p class="dica dica-grupo">Use os Ids de um veículo, uma vaga e um usuário já cadastrados.</p>

                        <div class="linha-dupla">
                            <div class="input-group">
                                <label for="data_entrada">Entrada</label>
                                <input type="datetime-local" id="data_entrada" name="data_entrada"
                                       value="<%= editando ? paraInput(mv.getDataEntrada()) : agora %>" required>
                            </div>
                            
                            <div class="input-group">
                                <label for="data_saida">Saída <span class="opcional">(opcional)</span></label>
                                <input type="datetime-local" id="data_saida" name="data_saida" value="<%= editando ? paraInput(mv.getDataSaida()) : "" %>">
                            </div>
                        </div>
                            
                        <div class="input-group">
                           <label for="valor">Valor <span class="opcional">(opcional)</span></label>
                           <input type="number" min="0.00" step="0.01" placeholder="0.00" id="valor" name="valor" value="<%= valor != null ? valor : "" %>">
                           <p class="dica">Deixe saída e valor em branco enquanto o veículo estiver no pátio.</p>
                       </div>

                       <div class="acoes-form">
                           <button type="submit" class="btn btn-submit">Salvar</button>
                           <a href="<%= request.getContextPath() %>/home/app/operacao/movimentacao.jsp" class="btn btn-claro">Cancelar</a>
                       </div>
        
                    </form>
                </div>

            </div>
        </div>
                       
    </body>
</html>

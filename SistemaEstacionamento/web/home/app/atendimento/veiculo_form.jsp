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

    private static String rotulo(String s) {
        if (s == null || s.isEmpty()) return "";
        if (s.equals("CAMINHAO")) return "Caminhão";
        return s.substring(0, 1) + s.substring(1).toLowerCase();
    }
%>

<%
    String action = "new";
    Veiculo ve = null;
    String id = request.getParameter("id");
    if (id != null) {
        ve = new VeiculoDAO().getUnique(Integer.parseInt(id));
        if (ve != null) action = "update";
    }
    boolean editando = (ve != null);

    String[] tipos = {"CARRO", "MOTO", "CAMINHAO"};
    String tipoAtual = editando ? ve.getTipo() : "";
%>

<!DOCTYPE html>
<html lang="pt-BR">
    
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Cadastro Veículo</title>
        <link rel="stylesheet" href="<%= request.getContextPath() %>/css/atendimento/veiculo.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    
    <body>
        
        <%@include file="/home/app/modulos.jsp"%>

        <div class="pagina estreita">
            <div class="card">

                <div class="card-topo">
                    <div>
                        <h1><%= editando ? "Editar veículo" : "Novo veículo" %></h1>
                        <p class="sub">Dados do veículo e de quem é o dono.</p>
                    </div>
                </div>
                        
            <div class="card-corpo">
                <form action="<%= request.getContextPath() %>/home?task=veiculo&action=<%= action %>" method="post">

                    <div class="input-group">
                        <label for="id">Id</label>
                        <input type="text" pattern="[0-9]*" inputmode="numeric" id="id" name="id" placeholder="Somente números" value="<%= editando ? ve.getId() : "" %>" required <%= editando ? "readonly" : "" %>>
                        <p class="dica"><%= editando ? "O Id não pode ser alterado." : "Número que identifica este veículo." %></p>
                    </div>
                    
                    <div class="linha-dupla">
                        <div class="input-group">
                            <label for="placa">Placa</label>
                            <input type="text" id="placa" name="placa" maxlength="7" pattern="[A-Z]{3}[0-9][A-Z0-9][0-9]{2}" title="Placa no formato ABC1234 ou ABC1D23" placeholder="ABC1D23" class="maiusculo" autocomplete="off" oninput="this.value = this.value.replace(/[^A-Za-z0-9]/g, '').toUpperCase()" value="<%= editando ? esc(ve.getPlaca()) : "" %>" required>
                        </div>
                        
                        <div class="input-group">
                                <label for="tipo">Tipo</label>
                                <select id="tipo" name="tipo">
                                    <% for (String t : tipos) { %>
                                        <option value="<%= t %>" <%= t.equals(tipoAtual) ? "selected" : "" %>><%= rotulo(t) %></option>
                                    <% } %>
                                </select>
                            </div>
                        </div>
                                
                        <div class="linha-dupla">
                            <div class="input-group">
                                <label for="modelo">Modelo</label>
                                <input type="text" id="modelo" name="modelo" maxlength="60" placeholder="Ex: Onix" value="<%= editando ? esc(ve.getModelo()) : "" %>" required>
                            </div>

                            <div class="input-group">
                                <label for="cor">Cor</label>
                                <input type="text" id="cor" name="cor" maxlength="30" placeholder="Ex: Prata" value="<%= editando ? esc(ve.getCor()) : "" %>" required>
                            </div>
                        </div>
                            
                        <div class="input-group">
                            <label for="cliente_id">Cliente Id</label>
                            <input type="text" pattern="[0-9]*" inputmode="numeric" id="cliente_id" name="cliente_id"
                                   placeholder="Id do cliente"
                                   value="<%= editando ? ve.getClienteId() : "" %>" required>
                            <p class="dica">Use o Id de um cliente já cadastrado.</p>
                        </div>

                        <div class="acoes-form">
                            <button type="submit" class="btn btn-submit">Salvar</button>
                            <a href="<%= request.getContextPath() %>/home/app/atendimento/veiculo.jsp" class="btn btn-claro">Cancelar</a>
                        </div>

                    </form>
                </div>

            </div>
        </div>
        
    </body>
</html>

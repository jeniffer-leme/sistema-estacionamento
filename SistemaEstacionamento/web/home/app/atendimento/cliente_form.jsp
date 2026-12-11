<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Cliente" %>
<%@page import="model.ClienteDAO" %>

<%!
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
%>

<%
    String action = "new";
    Cliente ct = null;
    String id = request.getParameter("id");
    if (id != null) {
        ct = new ClienteDAO().getUnique(Integer.parseInt(id));
        if (ct != null) action = "update";
    }
    boolean editando = (ct != null);
%>

<!DOCTYPE html>
<html lang="pt-BR">
    
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Cadastro Cliente</title>
        <link rel="stylesheet" href="<%= request.getContextPath() %>/css/atendimento/cliente.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    
    <body>
        
        <%@include file="/home/app/modulos.jsp"%>
        
        <div class="pagina estreita">
            <div class="card">

                <div class="card-topo">
                    <div>
                        <h1><%= editando ? "Editar cliente" : "Novo cliente" %></h1>
                        <p class="sub">Dados de contato de quem usa o estacionamento.</p>
                    </div>
                </div>
                        
                <div class="card-corpo">
                    <form action="<%= request.getContextPath() %>/home?task=cliente&action=<%= action %>" method="post">

                        <div class="input-group">
                            <label for="id">Id</label>
                            <input type="text" pattern="[0-9]*" inputmode="numeric" id="id" name="id" placeholder="Somente números" value="<%= editando ? ct.getId() : "" %>" required <%= editando ? "readonly" : "" %>>
                            <p class="dica"><%= editando ? "O Id não pode ser alterado." : "Número que identifica este cliente." %></p>
                        </div>
                 
                        <div class="input-group">
                            <label for="nome">Nome</label>
                            <input type="text" id="nome" name="nome" placeholder="Nome completo" value="<%= editando ? esc(ct.getNome()) : "" %>" required>
                        </div>
                        
                        <div class="linha-dupla">
                            <div class="input-group">
                                <label for="cpf">CPF</label>
                                <input type="text" id="cpf" name="cpf" inputmode="numeric" maxlength="14" placeholder="000.000.000-00" pattern="[0-9]{3}\.[0-9]{3}\.[0-9]{3}-[0-9]{2}" title="Digite os 11 números do CPF" value="<%= editando ? esc(ct.getCpf()) : "" %>" required>
                            </div>

                            <div class="input-group">
                                <label for="telefone">Telefone</label>
                                <input type="text" id="telefone" name="telefone" inputmode="tel" maxlength="15" placeholder="(00) 00000-0000" pattern="\([0-9]{2}\) [0-9]{4,5}-[0-9]{4}" title="Digite o DDD e o número do telefone" value="<%= editando ? esc(ct.getTelefone()) : "" %>" required>
                            </div>
                        </div>

                        <div class="input-group">
                            <label for="email">Email <span class="opcional">(opcional)</span></label>
                            <input type="text" id="email" name="email" inputmode="email" placeholder="nome@exemplo.com" pattern="[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}" title="Digite um email válido, como nome@exemplo.com" value="<%= (editando && ct.getEmail() != null) ? esc(ct.getEmail()) : "" %>">
                        </div>
                        
                        <div class="acoes-form">
                            <button type="submit" class="btn btn-submit">Salvar</button>
                            <a href="<%= request.getContextPath() %>/home/app/atendimento/cliente.jsp" class="btn btn-claro">Cancelar</a>
                        </div>

                    </form>
                </div>

            </div>
        </div>
                        
        <script>
            function soNumeros(v) {
                return v.replace(/\D/g, "");
            }

            function formatarCpf(v) {
                var d = soNumeros(v).slice(0, 11);
                var saida = d.slice(0, 3);
                if (d.length > 3) saida += "." + d.slice(3, 6);
                if (d.length > 6) saida += "." + d.slice(6, 9);
                if (d.length > 9) saida += "-" + d.slice(9, 11);
                return saida;
            }

            function formatarTelefone(v) {
                var d = soNumeros(v).slice(0, 11);
                if (d.length === 0) return "";
                if (d.length <= 2) return "(" + d;
                if (d.length <= 6) return "(" + d.slice(0, 2) + ") " + d.slice(2);
                if (d.length <= 10) return "(" + d.slice(0, 2) + ") " + d.slice(2, 6) + "-" + d.slice(6);
                return "(" + d.slice(0, 2) + ") " + d.slice(2, 7) + "-" + d.slice(7);
            }

            var cpf = document.getElementById("cpf");
            var telefone = document.getElementById("telefone");

            // Formata enquanto digita
            cpf.addEventListener("input", function () { cpf.value = formatarCpf(cpf.value); });
            telefone.addEventListener("input", function () { telefone.value = formatarTelefone(telefone.value); });

            // Formata o valor que já veio do banco (ao editar)
            cpf.value = formatarCpf(cpf.value);
            telefone.value = formatarTelefone(telefone.value);
        </script>
                        
    </body>
</html>

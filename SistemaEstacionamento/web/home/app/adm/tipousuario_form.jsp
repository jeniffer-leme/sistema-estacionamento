<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.TipoUsuario" %>
<%@page import="model.TipoUsuarioDAO" %>

<%!
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
%>

<%
    String action = "new";
    TipoUsuario tpUs = null;
    String id = request.getParameter("id");
    if (id != null) {
        tpUs = new TipoUsuarioDAO().getUnique(Integer.parseInt(id));
        if (tpUs != null) action = "update";
    }
    boolean editando = (tpUs != null);
%>

<!DOCTYPE html>
<html lang="pt-BR">
    
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Cadastro Tipo de Usuário</title>
        <link rel="stylesheet" href="<%= request.getContextPath() %>/css/adm/tipousuario.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    
    <body>

        <%@include file="/home/app/modulos.jsp"%>

        <div class="pagina estreita">
            <div class="card">

                <div class="card-topo">
                    <div>
                        <h1><%= editando ? "Editar tipo de usuário" : "Novo tipo de usuário" %></h1>
                        <p class="sub">Defina o nome e os módulos que este tipo pode acessar.</p>
                    </div>
                </div>

                <div class="card-corpo">
                    
                    <form action="<%= request.getContextPath() %>/home?task=tipousuario&action=<%= action %>" method="post">

                        <div class="input-group">
                            <label for="id">Id</label>
                            <input type="text" pattern="[0-9]*" inputmode="numeric" id="id" name="id" placeholder="Somente números" value="<%= editando ? tpUs.getId() : "" %>" required <%= editando ? "readonly" : "" %>>
                            <p class="dica"><%= editando ? "O Id não pode ser alterado." : "Número que identifica este tipo." %></p>
                        </div>

                        <div class="input-group">
                            <label for="nome">Nome</label>
                            <input type="text" id="nome" name="nome" placeholder="Ex: Gerente" value="<%= editando ? esc(tpUs.getNome()) : "" %>">
                        </div>

                        <div class="input-group">
                            <label>Módulos com acesso</label>

                            <label class="check adm">
                                <input type="checkbox" name="modulo_administrativo" value="S" <%= (editando && "S".equals(tpUs.getModuloAdministrativo())) ? "checked" : "" %>>
                                Módulo Administrativo
                            </label>

                            <label class="check atend">
                                <input type="checkbox" name="modulo_atendimento" value="S" <%= (editando && "S".equals(tpUs.getModuloAtendimento())) ? "checked" : "" %>>
                                Módulo Atendimento
                            </label>

                            <label class="check oper">
                                <input type="checkbox" name="modulo_operacao" value="S" <%= (editando && "S".equals(tpUs.getModuloOperacao())) ? "checked" : "" %>>
                                Módulo Operação
                            </label>
                        </div>

                        <div class="acoes-form">
                            <button type="submit" class="btn btn-submit">Salvar</button>
                            <a href="<%= request.getContextPath() %>/home/app/adm/tipousuario.jsp" class="btn btn-claro">Cancelar</a>
                        </div>

                    </form>
                </div>

            </div>
        </div>

    </body>
</html> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    // Escapa texto para exibir com segurança dentro do HTML
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
%>
<%
    String titulo = (String) request.getAttribute("titulo");
    String msg = (String) request.getAttribute("msg");

    // Quando o erro vem do servidor (web.xml), usa o código HTTP
    Integer status = (Integer) request.getAttribute("jakarta.servlet.error.status_code");

    if (titulo == null || titulo.isEmpty()) {
        if (status != null && status == 404) {
            titulo = "Página não encontrada";
            if (msg == null) msg = "O endereço que você tentou abrir não existe.";
        } else if (status != null && status == 403) {
            titulo = "Acesso negado";
            if (msg == null) msg = "Você não tem permissão para acessar esta página.";
        } else {
            titulo = "Algo deu errado";
        }
    }
    if (msg == null || msg.isEmpty()) {
        msg = "Ocorreu um erro inesperado. Tente novamente.";
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
    
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Erro | Sistema</title>
        <link rel="stylesheet" href="<%= request.getContextPath() %>/css/login.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    
    <body>

        <div class="login-card">

            <div class="login-topo erro">
                <div class="logo">!</div>
                <h1><%= esc(titulo) %></h1>
            </div>

            <div class="login-corpo">
                <p class="erro-texto"><%= esc(msg) %></p>
                <a href="javascript:history.back()" class="btn-submit">Voltar</a>
                <a href="<%= request.getContextPath() %>/home/app/menu.jsp" class="btn-secundario">Ir para o início</a>
            </div>

        </div>

    </body>
</html>
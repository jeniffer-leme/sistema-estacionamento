<%@page import="model.Usuario"%>
<%@page import="model.TipoUsuario"%>

<%
    String nomeUsuarioSessao = "";
    if( ( session != null ) && ( session.getAttribute("usuario_sessao") != null ) ) {
        Usuario usuarioSessao = (Usuario) session.getAttribute("usuario_sessao");
        nomeUsuarioSessao = usuarioSessao.getId() + " " + usuarioSessao.getNome();
    }
    nomeUsuarioSessao = nomeUsuarioSessao.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;");

    TipoUsuario tipoUsuarioSessao = null;
    if( ( session != null ) && ( session.getAttribute("tipo_usuario_sessao") != null ) ) {
        tipoUsuarioSessao = (TipoUsuario) session.getAttribute("tipo_usuario_sessao");
    }

    boolean ehAdministrador = ( tipoUsuarioSessao != null ) && "S".equals( tipoUsuarioSessao.getModuloAdministrativo() );
    boolean ehAtendimento   = ( tipoUsuarioSessao != null ) && "S".equals( tipoUsuarioSessao.getModuloAtendimento() );
    boolean ehOperacao = ( tipoUsuarioSessao != null ) && "S".equals( tipoUsuarioSessao.getModuloOperacao() );

    String menuCtx = request.getContextPath();
    String uri = request.getRequestURI();
%>

<link rel="stylesheet" href="<%= menuCtx %>/css/modulos.css">

<nav class="menu-barra">
    <div class="menu-conteudo">

        <a class="menu-marca" href="<%= menuCtx %>/home/app/menu.jsp">
            <span class="menu-p">P</span>Estacionamento
        </a>

        <a class="menu-link <%= uri.endsWith("/menu.jsp") ? "ativo" : "" %>"
           href="<%= menuCtx %>/home/app/menu.jsp">Home</a>

        <% if( ehAdministrador ) { %>
            <a class="menu-link <%= uri.contains("/tipousuario") ? "ativo" : "" %>"
               href="<%= menuCtx %>/home/app/adm/tipousuario.jsp">Tipos Usuário</a>

            <a class="menu-link <%= uri.contains("/usuario") ? "ativo" : "" %>"
               href="<%= menuCtx %>/home/app/adm/usuario.jsp">Usuários</a>

            <a class="menu-link <%= uri.contains("/vaga") ? "ativo" : "" %>"
               href="<%= menuCtx %>/home/app/adm/vaga.jsp">Vagas</a>
        <% } %>
        
        <% if( ehAtendimento ) { %>
            <a class="menu-link <%= uri.contains("/cliente") ? "ativo" : "" %>" 
               href="<%= menuCtx %>/home/app/atendimento/cliente.jsp">Clientes</a>
               
            <a class="menu-link <%= uri.contains("/veiculo") ? "ativo" : "" %>" 
               href="<%= menuCtx %>/home/app/atendimento/veiculo.jsp">Veículos</a>
        <% } %> 
        
        <% if( ehOperacao ) { %>
            <a class="menu-link <%= uri.contains("/movimentacao") ? "ativo" : "" %>"
               href="<%= menuCtx %>/home/app/operacao/movimentacao.jsp">Movimentações</a>
        <% } %>

        <span class="menu-espaco"></span>

        <span class="menu-usuario"><%= nomeUsuarioSessao %></span>
        <a class="menu-sair" href="<%= menuCtx %>/home?task=logout">Sair</a>

    </div>
</nav>
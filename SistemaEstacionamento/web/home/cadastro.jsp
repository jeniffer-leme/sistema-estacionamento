<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
%>
<%
    String msg = (String) request.getAttribute("msg");
    String nome = (String) request.getAttribute("nome");
    String email = (String) request.getAttribute("email");

    // Preenchidos pelo FrontController quando o cadastro acabou de ser concluído
    Object idCadastrado = request.getAttribute("idCadastrado");
    String nomeCadastrado = (String) request.getAttribute("nomeCadastrado");
    boolean concluido = (idCadastrado != null);
%>

<!DOCTYPE html>
<html lang="pt-BR">
    
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Cadastro | Sistema</title>
        <link rel="stylesheet" href="<%= request.getContextPath() %>/css/login.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    
    <body>
        <div class="login-card">

            <% if (concluido) { %>

                <div class="login-topo sucesso">
                    <div class="logo">✓</div>
                    <h1>Cadastro concluído</h1>
                    <p class="login-sub">Bem-vindo(a), <%= esc(nomeCadastrado) %></p>
                </div>

                <div class="login-corpo">
                    <div class="id-destaque">
                        <span>Seu ID de acesso</span>
                        <strong><%= esc(String.valueOf(idCadastrado)) %></strong>
                    </div>

                    <p class="erro-texto">
                        Guarde este número: é com ele e com a senha que você cadastrou que você entra no sistema. Um administrador precisa liberar os módulos do seu perfil antes do primeiro uso.
                    </p>

                    <a href="<%= request.getContextPath() %>/home?task=login" class="btn-submit">Ir para o login</a>
                </div>

            <% } else { %>

                <div class="login-topo">
                    <div class="logo">E</div>
                    <h1>Criar conta</h1>
                    <p class="login-sub">Preencha os dados para se cadastrar</p>
                </div>

                <div class="login-corpo">

                    <% if (msg != null) { %>
                        <div class="alert" role="alert"><%= esc(msg) %></div>
                    <% } %>

                    <form action="<%= request.getContextPath() %>/home?task=cadastro" method="post">

                        <div class="input-group">
                            <label for="nome">Nome</label>
                            <input type="text" id="nome" name="nome" maxlength="100" value="<%= esc(nome) %>" placeholder="Nome completo" autocomplete="name" required autofocus>
                        </div>

                        <div class="input-group">
                            <label for="email">Email</label>
                            <input type="text" id="email" name="email" maxlength="100" value="<%= esc(email) %>" inputmode="email" placeholder="nome@exemplo.com" autocomplete="email" pattern="[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}" title="Digite um email válido, como nome@exemplo.com" required>
                        </div>

                        <div class="input-group">
                            <label for="senha">Senha</label>
                            <div class="senha-campo">
                                <input type="password" id="senha" name="senha" placeholder="Digite sua senha" autocomplete="current-password" required>
                                <button type="button" class="btn-ver" id="btnVer">Mostrar</button>
                            </div>
                        </div>

                        <div class="input-group">
                            <label for="confirmar_senha">Confirmar senha</label>
                            <input type="password" id="confirmar_senha" name="confirmar_senha" placeholder="Digite a senha novamente" autocomplete="new-password" required>
                            <p class="dica">Seu ID de acesso será gerado automaticamente ao concluir.</p>
                        </div>

                        <button type="submit" class="btn-submit">Cadastrar</button>
                    </form>

                    <a class="btn-secundario" href="<%= request.getContextPath() %>/home?task=login">Já tenho conta</a>

                    <p class="login-rodape">Controle de estacionamento</p>
                </div>

                <script>
                    var campo = document.getElementById("senha");
                    var confirmar = document.getElementById("confirmar_senha");
                    var botao = document.getElementById("btnVer");

                    botao.addEventListener("click", function () {
                        var oculta = campo.type === "password";
                        campo.type = oculta ? "text" : "password";
                        confirmar.type = campo.type;
                        botao.textContent = oculta ? "Ocultar" : "Mostrar";
                    });

                    // Avisa na hora se as duas senhas forem diferentes
                    function conferirSenhas() {
                        confirmar.setCustomValidity(
                            confirmar.value !== campo.value ? "As senhas não são iguais." : "");
                    }
                    campo.addEventListener("input", conferirSenhas);
                    confirmar.addEventListener("input", conferirSenhas);
                </script>

            <% } %>

        </div>
    </body>
</html>
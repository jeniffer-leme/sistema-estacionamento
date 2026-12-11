<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="java.util.HashSet" %>
<%@page import="java.time.LocalDateTime" %>
<%@page import="java.time.format.DateTimeFormatter" %>
<%@page import="model.Usuario" %>
<%@page import="model.UsuarioDAO" %>
<%@page import="model.Vaga" %>
<%@page import="model.VagaDAO" %>
<%@page import="model.Veiculo" %>
<%@page import="model.VeiculoDAO" %>
<%@page import="model.Movimentacao" %>
<%@page import="model.MovimentacaoDAO" %>

<%!
    private static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }

    private static String rotulo(String s) {
        if (s == null || s.isEmpty()) return "";
        if (s.equals("MANUTENCAO")) return "Manutenção";
        if (s.equals("CAMINHAO")) return "Caminhão";
        if (s.equals("PCD")) return "PcD";
        return s.substring(0, 1) + s.substring(1).toLowerCase();
    }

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

    // Dados para as listas de seleção
    ArrayList<Veiculo> veiculos = new VeiculoDAO().getAll();
    ArrayList<Vaga> vagas = new VagaDAO().getAll();
    ArrayList<Usuario> usuarios = new UsuarioDAO().getAll();

    // Veículos que já estão no pátio (movimentação sem saída)
    HashSet<String> noPatio = new HashSet<String>();
    for (Movimentacao m : new MovimentacaoDAO().getAll()) {
        if (m.getDataSaida() == null) noPatio.add(String.valueOf(m.getVeiculoId()));
    }

    // Valores já escolhidos (ao editar) ou sugeridos (ao criar)
    String veiculoAtual = editando ? String.valueOf(mv.getVeiculoId()) : "";
    String vagaAtual = editando ? String.valueOf(mv.getVagaId()) : "";
    String usuarioAtual = editando ? String.valueOf(mv.getUsuarioId()) : "";
    if (!editando && session.getAttribute("usuario_sessao") != null) {
        usuarioAtual = String.valueOf(((Usuario) session.getAttribute("usuario_sessao")).getId());
    }

    String agora = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm"));
    Object valor = editando ? (Object) mv.getValor() : null;
    int vagasLivres = 0;
%>

<!DOCTYPE html>
<html lang="pt-BR">
    
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Cadastro Movimentação</title>
        <link rel="stylesheet" href="<%= request.getContextPath() %>/css/operacao/movimentacao.css">
        <link rel="icon" type="image/svg+xml" href="<%= request.getContextPath() %>/img/favicon.svg">
    </head>
    
    <script>
        var entrada = document.getElementById("data_entrada");
        var saida = document.getElementById("data_saida");

        // Impede escolher uma saída anterior à entrada
        function conferirDatas() {
            saida.min = entrada.value;

            if (saida.value && entrada.value && saida.value < entrada.value) {
                saida.setCustomValidity("A saída não pode ser anterior à entrada.");
            } else {
                saida.setCustomValidity("");
            }
        }

        entrada.addEventListener("change", conferirDatas);
        saida.addEventListener("change", conferirDatas);
        conferirDatas();
    </script>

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

                        <div class="input-group">
                            <label for="veiculo_id">Veículo</label>
                            <select id="veiculo_id" name="veiculo_id" required>
                                <option value="">Selecione o veículo...</option>
                                <% for (Veiculo v : veiculos) {
                                       String vid = String.valueOf(v.getId());
                                       boolean selecionado = vid.equals(veiculoAtual);
                                       boolean ocupado = noPatio.contains(vid) && !selecionado;
                                %>
                                    <option value="<%= vid %>" <%= selecionado ? "selected" : "" %> <%= ocupado ? "disabled" : "" %>>
                                        <%= esc(v.getPlaca()) %> - <%= esc(v.getModelo()) %><%= ocupado ? " (já no pátio)" : "" %>
                                    </option>
                                <% } %>
                            </select>
                        </div>

                        <div class="input-group">
                            <label for="vaga_id">Vaga</label>
                            <select id="vaga_id" name="vaga_id" required>
                                <option value="">Selecione a vaga...</option>
                                <% for (Vaga g : vagas) {
                                       String gid = String.valueOf(g.getId());
                                       boolean selecionada = gid.equals(vagaAtual);
                                       boolean livre = "LIVRE".equals(g.getStatus());

                                       // Numa movimentação nova, só mostra vagas livres
                                       if (!editando && !livre) continue;
                                       if (livre) vagasLivres++;
                                %>
                                    <option value="<%= gid %>" <%= selecionada ? "selected" : "" %>>
                                        <%= esc(g.getNumero()) %> - <%= esc(g.getSetor()) %> - <%= rotulo(g.getTipo()) %><%= livre ? "" : " (" + rotulo(g.getStatus()) + ")" %>
                                    </option>
                                <% } %>
                            </select>
                            <% if (!editando && vagasLivres == 0) { %>
                                <p class="dica aviso">Não há nenhuma vaga livre no momento.</p>
                            <% } else if (!editando) { %>
                                <p class="dica">Só aparecem as vagas livres.</p>
                            <% } %>
                        </div>

                        <div class="input-group">
                            <label for="usuario_id">Atendente</label>
                            <select id="usuario_id" name="usuario_id" required>
                                <option value="">Selecione o usuário...</option>
                                <% for (Usuario u : usuarios) {
                                       String uid = String.valueOf(u.getId());
                                %>
                                    <option value="<%= uid %>" <%= uid.equals(usuarioAtual) ? "selected" : "" %>>
                                        <%= esc(u.getNome()) %>
                                    </option>
                                <% } %>
                            </select>
                        </div>

                        <div class="linha-dupla">
                            <div class="input-group">
                                <label for="data_entrada">Entrada</label>
                                <input type="datetime-local" id="data_entrada" name="data_entrada" value="<%= editando ? paraInput(mv.getDataEntrada()) : agora %>" required>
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
package controller;

import framework.log.ExceptionLogTrack;
import java.io.IOException;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.time.LocalDateTime;
import model.Cliente;
import model.ClienteDAO;
import model.Movimentacao;
import model.MovimentacaoDAO;
import model.TipoUsuario;
import model.TipoUsuarioDAO;
import model.Usuario;
import model.UsuarioDAO;
import model.Vaga;
import model.VagaDAO;
import model.Veiculo;
import model.VeiculoDAO;

public class FrontController extends HttpServlet {
    private static final int TIPO_USUARIO_CADASTRO = 1;
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        String task = req.getParameter("task");
        
        try {
        
            switch (task) {
                
                case "login": doDefault(req, resp); break;
                
                case "logout": doGetLogout(req, resp); break;

                case "tipousuario": doGetTipoUsuario(req, resp); break;
                
                case "usuario": doGetUsuario(req, resp); break;
                
                case "vaga": doGetVaga(req, resp); break;
                
                case "cliente": doGetCliente(req, resp); break;
                
                case "veiculo": doGetVeiculo(req, resp); break;
                
                case "movimentacao": doGetMovimentacao(req, resp); break;
                
                case "cadastro": doGetCadastro(req, resp); break;

                case null:
                default:
                    doDefault(req, resp);

            }
            
        } catch (SQLException e) {
            // erro do banco: registro em uso, Id repetido, Id que não existe...
            ExceptionLogTrack.getInstance().addLog(e);
            doError(req, resp, "Não foi possível concluir", Erros.traduzir(e));
            
        } catch (NumberFormatException e) {
            doError(req, resp, "Id inválido", "O Id informado não é um número válido.");
            
        } catch(Exception ex) {
            ExceptionLogTrack.getInstance().addLog(ex);
            throw new ServletException( ex );
        }
        
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        String task = req.getParameter("task");
        
        try {
        
            switch (task) {

                case "login": doPostLogin(req, resp); break;
                
                case "tipousuario": doPostTipoUsuario(req, resp); break;
                
                case "usuario": doPostUsuario(req, resp); break;
                
                case "vaga": doPostVaga(req, resp); break;
                
                case "cliente": doPostCliente(req, resp); break;
                
                case "veiculo": doPostVeiculo(req, resp); break;
                
                case "movimentacao": doPostMovimentacao(req, resp); break;
                
                case "cadastro": doPostCadastro(req, resp); break;

                case null:
                default:
                    doDefault(req, resp);

            }
            
        } catch (SQLException e) {
            ExceptionLogTrack.getInstance().addLog(e);
            doError(req, resp, "Não foi possível concluir", Erros.traduzir(e));
            
        } catch (NumberFormatException e) {
            doError(req, resp, "Dado inválido", "Um dos campos numéricos foi preenchido de forma inválida.");

        } catch(Exception ex) {
            ExceptionLogTrack.getInstance().addLog(ex);
            throw new ServletException( ex );
        }
        
    }

    private void doDefault(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        req.getRequestDispatcher("/home/login.jsp").forward(req, resp);
        
    }
    
    private void doError(HttpServletRequest req, HttpServletResponse resp, String titulo, String msg) throws ServletException, IOException {

        req.setAttribute("titulo", titulo);
        req.setAttribute("msg", msg);
        req.getRequestDispatcher("/home/erro.jsp").forward(req, resp);
    }
    
    // Texto vazio vira null (para colunas que aceitam NULL)
    private String vazioParaNulo(String s) {
        return ( s == null || s.isBlank() ) ? null : s.trim();
    }
    
    // Formato nome@dominio.com
    private boolean emailValido(String email) {
        return email != null
                && email.matches("^[A-Za-z0-9._%+\\-]+@[A-Za-z0-9.\\-]+\\.[A-Za-z]{2,}$");
    }
    
    
    
    private void doGetLogout(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        HttpSession sessao = req.getSession(false);
        if( sessao != null ) {
            sessao.removeAttribute("tipo_usuario_sessao");
            sessao.removeAttribute("usuario_sessao");
            sessao.invalidate();
        }
                
        req.getRequestDispatcher("/home/login.jsp").forward(req, resp);
    }
    
    private int lerId(HttpServletRequest req) {
        String v = req.getParameter("id");
        return (v == null || v.isBlank()) ? 0 : Integer.parseInt(v.trim());
    }
    
    // Administrador
    private void doGetTipoUsuario(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        String action = req.getParameter("action");
        
        if( ( action != null ) && ( action.equals("delete") ) ) {
            
            int id = Integer.parseInt( req.getParameter("id") );
            
            TipoUsuario usTp = new TipoUsuario(id); // bean
            
            TipoUsuarioDAO dao = new TipoUsuarioDAO(); // dao
            
            dao.delete(usTp);
            
        }
        
        resp.sendRedirect(req.getContextPath() + "/home/app/adm/tipousuario.jsp");
        
    }
    
    private void doGetUsuario(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        String action = req.getParameter("action");
        
        if( ( action != null ) && ( action.equals("delete") ) ) {
            
            int id = Integer.parseInt( req.getParameter("id") );
            
            // Não deixa o usuário logado excluir a si mesmo
            HttpSession sessao = req.getSession(false);
            if( ( sessao != null ) && ( sessao.getAttribute("usuario_sessao") != null ) ) {
                Usuario logado = (Usuario) sessao.getAttribute("usuario_sessao");
                if( logado.getId() == id ) {
                    doError(req, resp, "Não é possível excluir", "Você não pode excluir o próprio usuário enquanto está logado.");
                    return;
                }
            }
            
            Usuario us = new Usuario(id); // bean
            
            UsuarioDAO dao = new UsuarioDAO(); // dao
            
            dao.delete(us);
            
        }
        
        resp.sendRedirect(req.getContextPath() + "/home/app/adm/usuario.jsp");
        
    }
    
    private void doGetVaga(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        String action = req.getParameter("action");
        
        if( ( action != null ) && ( action.equals("delete") ) ) {
            
            int id = Integer.parseInt( req.getParameter("id") );
            
            Vaga vg = new Vaga(id); // bean
            
            VagaDAO dao = new VagaDAO(); // dao
            
            dao.delete(vg);
            
        }
        
        resp.sendRedirect(req.getContextPath() + "/home/app/adm/vaga.jsp");
        
    }
    
    // Atendimento
    private void doGetCliente(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        String action = req.getParameter("action");
        
        if( ( action != null ) && ( action.equals("delete") ) ) {
            
            int id = Integer.parseInt( req.getParameter("id") );
            
            Cliente ct = new Cliente(id); // bean
            
            ClienteDAO dao = new ClienteDAO(); // dao
            
            dao.delete(ct);
            
        }
        
        resp.sendRedirect(req.getContextPath() + "/home/app/atendimento/cliente.jsp");
        
    }
    
    private void doGetVeiculo(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        String action = req.getParameter("action");
        
        if( ( action != null ) && ( action.equals("delete") ) ) {
            
            int id = Integer.parseInt( req.getParameter("id") );
            
            Veiculo ve = new Veiculo(id); // bean
            
            VeiculoDAO dao = new VeiculoDAO(); // dao
            
            dao.delete(ve);
            
        }
        
        resp.sendRedirect(req.getContextPath() + "/home/app/atendimento/veiculo.jsp");
        
    }
    
    // Operação
    private void doGetMovimentacao(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        String action = req.getParameter("action");
        
        if( ( action != null ) && ( action.equals("delete") ) ) {
            
            int id = Integer.parseInt( req.getParameter("id") );
            
            Movimentacao mv = new Movimentacao(id); // bean
            
            MovimentacaoDAO dao = new MovimentacaoDAO(); // dao
            
            dao.delete(mv);
            
        }
        
        resp.sendRedirect(req.getContextPath() + "/home/app/operacao/movimentacao.jsp");
        
    }
    
    private void doGetCadastro(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        HttpSession sessao = req.getSession(false);
        if( ( sessao != null ) && ( sessao.getAttribute("cadastro_id") != null ) ) {
            req.setAttribute("idCadastrado", sessao.getAttribute("cadastro_id"));
            req.setAttribute("nomeCadastrado", sessao.getAttribute("cadastro_nome"));
            sessao.removeAttribute("cadastro_id");
            sessao.removeAttribute("cadastro_nome");
        }

        req.getRequestDispatcher("/home/cadastro.jsp").forward(req, resp);
    }

    
    
    
    private void doPostCadastro(HttpServletRequest req, HttpServletResponse resp) throws Exception {

        String nome = vazioParaNulo( req.getParameter("nome") );
        String email = vazioParaNulo( req.getParameter("email") );
        String senha = req.getParameter("senha");
        String confirmar = req.getParameter("confirmar_senha");

        if( nome == null ) nome = "";
        if( email == null ) email = "";
        if( senha == null ) senha = "";

        String erro = null;

        if( nome.isEmpty() || nome.length() > 100 ) {
            erro = "Informe o seu nome (até 100 caracteres).";
        } else if( !emailValido(email) || email.length() > 100 ) {
            erro = "Digite um email no formato nome@exemplo.com.";
        } else if( !senha.equals(confirmar) ) {
            erro = "A confirmação da senha não confere.";
        }

        if( erro != null ) {
            doErroCadastro(req, resp, erro, nome, email);
            return;
        }

        Usuario us = new Usuario(0); 
        us.setNome(nome);
        us.setEmail(email);
        us.setTipoUsuarioId(TIPO_USUARIO_CADASTRO);

        try {

            int idGerado = new UsuarioDAO().cadastrar(us, senha);

            HttpSession sessao = req.getSession(true);
            sessao.setAttribute("cadastro_id", idGerado);
            sessao.setAttribute("cadastro_nome", nome);

            resp.sendRedirect(req.getContextPath() + "/home?task=cadastro");

        } catch (SQLException e) {

            if( e.getErrorCode() == 1062 ) { // email repetido
                doErroCadastro(req, resp, "Já existe um usuário com este email.", nome, email);
                return;
            }
            if( e.getErrorCode() == 1452 ) { // tipo padrão não existe no banco
                ExceptionLogTrack.getInstance().addLog(e);
                doErroCadastro(req, resp, "O cadastro não está disponível no momento. Fale com o administrador.", nome, email);
                return;
            }
            throw e;
        }
    }

    private void doErroCadastro(HttpServletRequest req, HttpServletResponse resp, String msg, String nome, String email) throws ServletException, IOException {

        req.setAttribute("msg", msg);
        req.setAttribute("nome", nome);
        req.setAttribute("email", email);
        req.getRequestDispatcher("/home/cadastro.jsp").forward(req, resp);
    }

    private void doPostLogin(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        int id = Integer.parseInt( req.getParameter("id") );
        String senha = req.getParameter("senha");
        
        UsuarioDAO dao = new UsuarioDAO(); // dao
        
        Usuario us = dao.getUnique(id);
        
        Usuario usTry = new Usuario(id);
        usTry.setSenha(senha);
        
        Cookie cookieId = new Cookie( "id", String.valueOf(id) );
        cookieId.setMaxAge( 60 * 2 ); // segundos
        resp.addCookie(cookieId);
        
        if( ( us != null ) && ( us.getSenha().equals( usTry.getSenha() ) )  ) {
            
            TipoUsuario usTp = new TipoUsuarioDAO().getUnique( us.getTipoUsuarioId() );
            
            HttpSession sessao = req.getSession(false);
            if( sessao != null ) {
                sessao.invalidate();
            }
            
            sessao = req.getSession(true);
            sessao.setMaxInactiveInterval( 60 * 10 ); // segundos
            sessao.setAttribute("tipo_usuario_sessao", usTp);
            sessao.setAttribute("usuario_sessao", us);
            
            req.getRequestDispatcher("/home/app/menu.jsp").forward(req, resp);            
            
        } else {
            req.setAttribute("msg", "ID e/ou senha incorretos.");
            req.getRequestDispatcher("/home/login.jsp").forward(req, resp);
        }
        
    }
    
    // Administrador
    private void doPostTipoUsuario(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        String action = req.getParameter("action"); // new || update
        
        int id = Integer.parseInt( req.getParameter("id") );
        String nome = req.getParameter("nome");
        
        String moduloAdministrativo = req.getParameter("modulo_administrativo") != null ? "S" : "N";
        String moduloAtendimento = req.getParameter("modulo_atendimento") != null ? "S" : "N";
        String moduloOperacao = req.getParameter("modulo_operacao") != null ? "S" : "N";
        
        TipoUsuario usTp = new TipoUsuario(id); // bean
        usTp.setNome(nome);
        usTp.setModuloAdministrativo(moduloAdministrativo);
        usTp.setModuloAtendimento(moduloAtendimento);
        usTp.setModuloOperacao(moduloOperacao);
        
        TipoUsuarioDAO dao = new TipoUsuarioDAO(); // dao
        
        if( action.equals("new") ) dao.insert( usTp );
        
        if( action.equals("update") ) dao.update( usTp );
        
        resp.sendRedirect(req.getContextPath() + "/home/app/adm/tipousuario.jsp");
        
    }
    
    private void doPostUsuario(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        String action = req.getParameter("action"); // new || update
        
        int id = Integer.parseInt( req.getParameter("id") );
        String nome = req.getParameter("nome"); // sem o tratamento do vazio como null
        
        String email = req.getParameter("email").trim();
        if (!emailValido(email)) {
            doError(req, resp, "Email inválido", "Digite um email no formato nome@exemplo.com.");
            return;
        }
        
        String senha = req.getParameter("senha");
        int tipoUsuarioId = Integer.parseInt( req.getParameter("tipo_usuario_id") );
        
        Usuario us = new Usuario(id); // bean
        us.setNome(nome);
        us.setEmail(email);
        
        if( senha.length() > 20 ) {
            us.setSenhaHash(senha);
        } else {
            us.setSenha(senha);
        }
        
        us.setTipoUsuarioId(tipoUsuarioId);
        
        UsuarioDAO dao = new UsuarioDAO(); // dao
        
        if( action.equals("new") ) dao.cadastrar( us, senha ); // grava e calcula o hash com o Id gerado
        
        if( action.equals("update") ) dao.update( us );
        
        resp.sendRedirect(req.getContextPath() + "/home/app/adm/usuario.jsp");
        
    }
    
    private void doPostVaga(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        String action = req.getParameter("action"); // new || update
        
        int id = Integer.parseInt(req.getParameter("id"));
        String numero = req.getParameter("numero");
        String setor = req.getParameter("setor");
        String tipo = req.getParameter("tipo");
        String status = req.getParameter("status");

        Vaga vg = new Vaga(id);
        vg.setNumero(numero);
        vg.setSetor(setor);
        vg.setTipo(tipo);
        vg.setStatus(status);

        VagaDAO dao = new VagaDAO();

        if ("new".equals(action)) {
            dao.insert(vg);
        } else if ("update".equals(action)) {
            dao.update(vg);
        }

        resp.sendRedirect(req.getContextPath() + "/home/app/adm/vaga.jsp");

    }
    
    // Atendimento
    private void doPostCliente(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        String action = req.getParameter("action"); // new || update
        
        int id = lerId(req);
        String nome = req.getParameter("nome");
        
        String cpf = req.getParameter("cpf").replaceAll("\\D", "");
        if (cpf.length() != 11) {
            doError(req, resp, "CPF inválido", "O CPF precisa ter 11 números.");
            return;
        }
        
        String telefone = req.getParameter("telefone").replaceAll("\\D", "");
        if (telefone.length() < 10 || telefone.length() > 11) {
            doError(req, resp, "Telefone inválido", "O telefone precisa ter o DDD e 8 ou 9 números.");
            return;
        }
        
        String email = vazioParaNulo( req.getParameter("email") ); // email é opcional
        if (email != null && !emailValido(email)) {
            doError(req, resp, "Email inválido", "Digite um email no formato nome@exemplo.com.");
            return;
        }
        
        Cliente ct = new Cliente(id); // bean
        ct.setNome(nome);
        ct.setCpf(cpf);
        ct.setTelefone(telefone);
        ct.setEmail(email);
        
        
        ClienteDAO dao = new ClienteDAO(); // dao
        
        if( action.equals("new") ) dao.insert( ct );
        
        if( action.equals("update") ) dao.update( ct );
        
        resp.sendRedirect(req.getContextPath() + "/home/app/atendimento/cliente.jsp");
        
    }
    
    private void doPostVeiculo(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        
        String action = req.getParameter("action"); // new || update
        
        int id = Integer.parseInt( req.getParameter("id") );
        
        String placa = req.getParameter("placa");
        if (!placa.matches("[A-Z]{3}[0-9][A-Z0-9][0-9]{2}")) {
            doError(req, resp, "Placa inválida", "Digite a placa no formato ABC1234 ou ABC1D23.");
            return;
        }
        
        String modelo = req.getParameter("modelo");
        String cor = req.getParameter("cor");
        String tipo = req.getParameter("tipo");
        int clienteId = Integer.parseInt( req.getParameter("cliente_id") );
        
        Veiculo ve = new Veiculo(id); // bean
        ve.setPlaca(placa);
        ve.setModelo(modelo);
        ve.setCor(cor);
        ve.setTipo(tipo);
        ve.setClienteId(clienteId);
        
        
        VeiculoDAO dao = new VeiculoDAO(); // dao
        
        if( action.equals("new") ) dao.insert( ve );
        
        if( action.equals("update") ) dao.update( ve );
        
        resp.sendRedirect(req.getContextPath() + "/home/app/atendimento/veiculo.jsp");
        
    }
    
    // Operação
    private void doPostMovimentacao(HttpServletRequest req, HttpServletResponse resp) throws Exception {

        String action = req.getParameter("action"); // new || update

        int id = Integer.parseInt( req.getParameter("id") );
        int veiculoId = Integer.parseInt( req.getParameter("veiculo_id") );
        int vagaId = Integer.parseInt( req.getParameter("vaga_id") );
        int usuarioId = Integer.parseInt( req.getParameter("usuario_id") );

        String dataEntrada = req.getParameter("data_entrada");
        if (dataEntrada != null && !dataEntrada.isBlank()) {
            dataEntrada = dataEntrada.replace('T', ' ');
        }

        // Saída é opcional: campo em branco vira null (o veículo ainda está na vaga)
        String dataSaida = vazioParaNulo( req.getParameter("data_saida") );
        if (dataSaida != null) {
            dataSaida = dataSaida.replace('T', ' ');
        }

        if (dataSaida != null && dataEntrada != null) {
            LocalDateTime entrada = LocalDateTime.parse(dataEntrada.replace(' ', 'T'));
            LocalDateTime saida = LocalDateTime.parse(dataSaida.replace(' ', 'T'));

            if (saida.isBefore(entrada)) {
                doError(req, resp, "Datas inválidas", "A data de saída não pode ser anterior à data de entrada.");
                return;
            }
        }

        String valorParam = req.getParameter("valor");
        Double valor = (valorParam == null || valorParam.isBlank()) ? null : Double.parseDouble(valorParam.replace(',', '.'));

        Movimentacao mv = new Movimentacao(id); // bean
        mv.setVeiculoId(veiculoId);
        mv.setVagaId(vagaId);
        mv.setUsuarioId(usuarioId);
        mv.setDataEntrada(dataEntrada);
        mv.setDataSaida(dataSaida);
        mv.setValor(valor);

        MovimentacaoDAO dao = new MovimentacaoDAO(); // dao
        VagaDAO vagaDao = new VagaDAO();

        boolean aberta = (dataSaida == null); // sem saída = veículo ainda ocupando a vaga

        if( action.equals("new") ) {

            Vaga vaga = vagaDao.getUnique(vagaId);

            if( aberta && vaga != null && !"LIVRE".equals(vaga.getStatus()) ) {
                doError(req, resp, "Vaga indisponível", "A vaga " + vaga.getNumero() + " está " + vaga.getStatus() + ".");
                return;
            }

            dao.insert( mv );

            if( aberta ) {
                vagaDao.atualizarStatus(vagaId, "OCUPADA");
            }
        }

        if( action.equals("update") ) {

            Movimentacao antiga = dao.getUnique(id);
            boolean trocouVaga = ( antiga != null ) && ( antiga.getVagaId() != vagaId );

            Vaga nova = vagaDao.getUnique(vagaId);

            if( aberta && trocouVaga && nova != null && !"LIVRE".equals(nova.getStatus()) ) {
                doError(req, resp, "Vaga indisponível", "A vaga " + nova.getNumero() + " está " + nova.getStatus() + ".");
                return;
            }

            dao.update( mv );

            // Mudou de vaga: a antiga, se estava ocupada por esta movimentação, é liberada
            if( trocouVaga && antiga.getDataSaida() == null ) {
                Vaga velha = vagaDao.getUnique(antiga.getVagaId());
                if( velha != null && "OCUPADA".equals(velha.getStatus()) ) {
                    vagaDao.atualizarStatus(antiga.getVagaId(), "LIVRE");
                }
            }

            if( aberta ) {
                vagaDao.atualizarStatus(vagaId, "OCUPADA");
            } else if( nova != null && "OCUPADA".equals(nova.getStatus()) ) {
                vagaDao.atualizarStatus(vagaId, "LIVRE"); // saiu: libera, sem mexer em MANUTENCAO
            }
        }

        resp.sendRedirect(req.getContextPath() + "/home/app/operacao/movimentacao.jsp");
    }
    
}
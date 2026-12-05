package model;

import framework.config.AppConfig;
import framework.dao.DataAccessObject;
import framework.dao.DataBaseConnections;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

public class UsuarioDAO extends DataAccessObject<Usuario> {

    @Override
    public void insert(Usuario t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try {
            String dml = "INSERT INTO usuario (nome, email, senha, id_tipo_usuario) values (?, ?, ?, ?)";

            try (PreparedStatement preparedStatement = connection.prepareStatement(dml)) {

            preparedStatement.setString(1, t.getNome());
            preparedStatement.setString(2, t.getEmail());
            preparedStatement.setString(3, t.getSenha());
            preparedStatement.setInt(4, t.getTipoUsuarioId()); // Corrigido para Int e id_tipo_usuario

            if (AppConfig.getInstance().getConfig("settings", "verbose").equals("true")) {
                System.out.println(preparedStatement);
            }

            preparedStatement.execute();

            }
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
    }

    @Override
    public void update(Usuario t) throws Exception {
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try {
            String dml = "UPDATE usuario SET nome = ?, email = ?, senha = ?, id_tipo_usuario = ? WHERE id = ?";

            try (PreparedStatement preparedStatement = connection.prepareStatement(dml)) {

            preparedStatement.setString(1, t.getNome());
            preparedStatement.setString(2, t.getEmail());
            preparedStatement.setString(3, t.getSenha());
            preparedStatement.setInt(4, t.getTipoUsuarioId()); // Corrigido para Int
            preparedStatement.setInt(5, t.getId());

            if (AppConfig.getInstance().getConfig("settings", "verbose").equals("true")) {
                System.out.println(preparedStatement);
            }

            preparedStatement.execute();

            }
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
    }

    @Override
    public void delete(Usuario t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try {
            String dml = "DELETE FROM usuario WHERE id = ?";

            try (PreparedStatement preparedStatement = connection.prepareStatement(dml)) {

            preparedStatement.setInt(1, t.getId());

            if (AppConfig.getInstance().getConfig("settings", "verbose").equals("true")) {
                System.out.println(preparedStatement);
            }

            preparedStatement.execute();

            }
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
    }

    @Override
    public Usuario getUnique(Object... values) throws Exception {
        Usuario resultado = null;
        
        String dql = "SELECT * FROM usuario WHERE id = ?";
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try (PreparedStatement preparedStatement = connection.prepareStatement(dql)) {
        
            preparedStatement.setInt(1, (int) values[0]);

            if (AppConfig.getInstance().getConfig("settings", "verbose").equals("true")) {
                System.out.println(preparedStatement);
            }

            try (ResultSet resultSet = preparedStatement.executeQuery()) {

                if (resultSet.next()) {
                resultado = new Usuario((int) resultSet.getObject(1));

                resultado.setNome((String) resultSet.getObject(2));
                resultado.setEmail((String) resultSet.getObject(3));
                resultado.setSenhaHash((String) resultSet.getObject(4));

                resultado.setTipoUsuarioId((int) resultSet.getObject(5)); // Corrigido para int
                }
        
            }

        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
        
        return resultado;
    }

    @Override
    public ArrayList<Usuario> getAll() throws Exception {
        ArrayList<Usuario> resultado = new ArrayList<>();
        
        String dql = "SELECT * FROM usuario";
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try (Statement statement = connection.createStatement();
             ResultSet resultSet = statement.executeQuery(dql)) {
        
            while (resultSet.next()) {

                Usuario usuario = new Usuario((int) resultSet.getObject(1));

                usuario.setNome((String) resultSet.getObject(2));
                usuario.setEmail((String) resultSet.getObject(3));
                usuario.setSenhaHash((String) resultSet.getObject(4));
                usuario.setTipoUsuarioId((int) resultSet.getObject(5)); // Corrigido para int

                resultado.add(usuario);
            }
        
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
        
        return resultado;
    }
}
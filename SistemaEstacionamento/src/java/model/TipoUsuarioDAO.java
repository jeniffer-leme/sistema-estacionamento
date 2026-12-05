package model;

import framework.config.AppConfig;
import framework.dao.DataAccessObject;
import framework.dao.DataBaseConnections;
import java.sql.ResultSet;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.ArrayList;

public class TipoUsuarioDAO extends DataAccessObject <TipoUsuario> {

    @Override
    public void insert(TipoUsuario t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try {
            String dml = "INSERT INTO tipo_usuario (nome, modulo_administrativo, modulo_atendimento, modulo_operacao) values (?, ?, ?, ?)";

            try (PreparedStatement preparedStatement = connection.prepareStatement(dml)) {

            preparedStatement.setString(1, t.getNome());
            preparedStatement.setString(2, t.getModuloAdministrativo());
            preparedStatement.setString(3, t.getModuloAtendimento());
            preparedStatement.setString(4, t.getModuloOperacao());

            if( AppConfig.getInstance().getConfig("settings", "verbose").equals("true") ) {
                System.out.println(preparedStatement);
            }

            preparedStatement.execute();

            }
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
        
    }

    @Override
    public void update(TipoUsuario t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try {
            String dml = "UPDATE tipo_usuario SET nome = ?, modulo_administrativo = ?, modulo_atendimento = ?, modulo_operacao = ? WHERE id = ?";

            try (PreparedStatement preparedStatement = connection.prepareStatement(dml)) {

            preparedStatement.setString(1, t.getNome());
            preparedStatement.setString(2, t.getModuloAdministrativo());
            preparedStatement.setString(3, t.getModuloAtendimento());
            preparedStatement.setString(4, t.getModuloOperacao());
            preparedStatement.setInt(5, t.getId()); 

            if( AppConfig.getInstance().getConfig("settings", "verbose").equals("true") ) {
                System.out.println(preparedStatement);
            }

            preparedStatement.execute();

            }
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
        
    }

    @Override
    public void delete(TipoUsuario t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try {
            String dml = "DELETE FROM tipo_usuario WHERE id = ?";

            try (PreparedStatement preparedStatement = connection.prepareStatement(dml)) {

            preparedStatement.setInt(1, t.getId());

            if( AppConfig.getInstance().getConfig("settings", "verbose").equals("true") ) {
                System.out.println(preparedStatement);
            }

            preparedStatement.execute();

            }
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
        
    }

    @Override
    public TipoUsuario getUnique(Object... values) throws Exception {
        
        TipoUsuario resultado = null;
        
        String dql = "SELECT * FROM tipo_usuario WHERE id = ?";
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try (PreparedStatement preparedStatement = connection.prepareStatement(dql)) {
        
            preparedStatement.setInt(1, (int) values[0]);

            if( AppConfig.getInstance().getConfig("settings", "verbose").equals("true") ) {
                System.out.println(preparedStatement);
            }

            try (ResultSet resultSet = preparedStatement.executeQuery()) {

                if (resultSet.next()) {

                    resultado = new TipoUsuario( (int) resultSet.getObject(1) );

                    resultado.setNome( (String) resultSet.getObject(2) );
                    resultado.setModuloAdministrativo( (String) resultSet.getObject(3) );
                    resultado.setModuloAtendimento( (String) resultSet.getObject(4) );
                    resultado.setModuloOperacao( (String) resultSet.getObject(5) );

                }

            }

        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
        
        return resultado;
        
    }

    @Override
    public ArrayList<TipoUsuario> getAll() throws Exception {
        
        ArrayList<TipoUsuario> resultado = new ArrayList<>();
        
        String dql = "SELECT * FROM tipo_usuario";
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try (Statement statement = connection.createStatement();
             ResultSet resultSet = statement.executeQuery(dql)) {
        
            while( resultSet.next() ) {

                TipoUsuario tipoUsuario = new TipoUsuario( (int) resultSet.getObject(1) );

                tipoUsuario.setNome( (String) resultSet.getObject(2) );
                tipoUsuario.setModuloAdministrativo( (String) resultSet.getObject(3) );
                tipoUsuario.setModuloAtendimento( (String) resultSet.getObject(4) );
                tipoUsuario.setModuloOperacao( (String) resultSet.getObject(5) );

                resultado.add(tipoUsuario);

            }
        
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
        
        return resultado;
        
    }

}
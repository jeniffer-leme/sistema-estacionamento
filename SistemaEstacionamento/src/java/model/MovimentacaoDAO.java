package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import framework.config.AppConfig;
import framework.dao.DataAccessObject;
import framework.dao.DataBaseConnections;
import java.sql.Timestamp;
import java.sql.Statement;

public class MovimentacaoDAO extends DataAccessObject <Movimentacao> {

    @Override
    public void insert(Movimentacao t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try {
            String dml = "INSERT INTO movimentacao (veiculo_id, vaga_id, usuario_id, data_entrada, data_saida, valor) values (?, ?, ?, ?, ?, ?)";

            try (PreparedStatement preparedStatement = connection.prepareStatement(dml)) {

            preparedStatement.setInt(1, t.getVeiculoId());
            preparedStatement.setInt( 2, t.getVagaId());
            preparedStatement.setInt( 3, t.getUsuarioId());

            preparedStatement.setString( 4, t.getDataEntrada());
            preparedStatement.setString( 5, t.getDataSaida());

            preparedStatement.setObject(6, t.getValor());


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
    public void update(Movimentacao t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try {
            String dml = "UPDATE movimentacao SET veiculo_id = ?, vaga_id = ?, usuario_id = ?, data_entrada = ?, data_saida = ?, valor = ? WHERE id = ?";

            try (PreparedStatement preparedStatement = connection.prepareStatement(dml)) {

            preparedStatement.setInt(1, t.getVeiculoId());
            preparedStatement.setInt( 2, t.getVagaId());
            preparedStatement.setInt( 3, t.getUsuarioId());

            preparedStatement.setString( 4, t.getDataEntrada());
            preparedStatement.setString( 5, t.getDataSaida());

            preparedStatement.setObject(6, t.getValor());

            preparedStatement.setInt(7, t.getId());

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
    public void delete(Movimentacao t) throws Exception {
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try {
            String dml = "DELETE FROM movimentacao WHERE id = ?";

            try (PreparedStatement preparedStatement = connection.prepareStatement(dml)) {
                preparedStatement.setInt( 1, t.getId() );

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
    public Movimentacao getUnique(Object... values) throws Exception {
        
        Movimentacao resultado = null;
        
        String dql = "SELECT * FROM movimentacao WHERE id = ?";
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try (PreparedStatement preparedStatement = connection.prepareStatement(dql)) {
            preparedStatement.setInt( 1,  (int) values[0] );

            if( AppConfig.getInstance().getConfig("settings", "verbose").equals("true") ) {
                System.out.println(preparedStatement);
            }
        
            try (ResultSet resultSet = preparedStatement.executeQuery()) {

                if (resultSet.next()) {

                    resultado = new Movimentacao( (int) resultSet.getObject(1) );

                    resultado.setVeiculoId((int) resultSet.getObject(2) );
                    resultado.setVagaId((int) resultSet.getObject(3) );
                    resultado.setUsuarioId((int) resultSet.getObject(4) );

                    if (resultSet.getObject(5) != null) {
                        resultado.setDataEntrada(resultSet.getObject(5).toString());
                    }

                    if( resultSet.getObject(6) != null ) { 
                        resultado.setDataSaida(resultSet.getObject(6).toString() ); 
                    }

                    java.math.BigDecimal valorBanco = resultSet.getBigDecimal(7);
                    resultado.setValor(valorBanco == null ? null : valorBanco.doubleValue());

                }
            }

        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
        
        return resultado;
        
    }

    @Override
    public ArrayList<Movimentacao> getAll() throws Exception {
        
        ArrayList<Movimentacao> resultado = new ArrayList<>();
        
        String dql = "SELECT * FROM vw_movimentacao_detalhe ORDER BY id";
        
        Connection connection = DataBaseConnections.getInstance().getConnection();
        
        try (Statement statement = connection.createStatement();
             ResultSet resultSet = statement.executeQuery(dql)) {
        
        while( resultSet.next() ) {
            
            Movimentacao movimentacao = new Movimentacao( (int) resultSet.getObject( 1 ) );
            
            movimentacao.setVeiculoId((int) resultSet.getObject(2) );
            movimentacao.setVagaId((int) resultSet.getObject(3) );
            movimentacao.setUsuarioId((int) resultSet.getObject(4) );
            
            
            Timestamp dataEntrada = resultSet.getTimestamp("data_entrada");
            movimentacao.setDataEntrada(dataEntrada != null ? dataEntrada.toLocalDateTime().toString() : null);

            Timestamp tsSaida = resultSet.getTimestamp("data_saida");
            movimentacao.setDataSaida(tsSaida != null ? tsSaida.toLocalDateTime().toString() : null);
            
            java.math.BigDecimal valorBanco = resultSet.getBigDecimal(7);
            movimentacao.setValor(valorBanco == null ? null : valorBanco.doubleValue());
            
            movimentacao.setVeiculoPlaca(resultSet.getString("veiculo_placa"));
            movimentacao.setVagaNumero(resultSet.getString("vaga_numero"));
            movimentacao.setUsuarioNome(resultSet.getString("usuario_nome"));
            
            resultado.add(movimentacao);
            
            }
        
        } finally {
            DataBaseConnections.getInstance().closeConnection(connection);
        }
        
        return resultado;
        
    }
    
}
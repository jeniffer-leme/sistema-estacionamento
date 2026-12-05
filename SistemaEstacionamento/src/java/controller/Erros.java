package controller;

import java.sql.SQLException;

public class Erros {

    // Transforma o erro do banco em uma frase que o usuário entende
    public static String traduzir(SQLException e) {
        String texto = e.getMessage() != null ? e.getMessage().toLowerCase() : "";

        switch (e.getErrorCode()) {

            case 1451: 
                return "Não é possível excluir: este registro está sendo usado em outro cadastro. "
                     + "Remova primeiro os registros ligados a ele.";

            case 1452: 
                return "Um dos Ids informados não existe. Confira o Id do cliente, veículo, "
                     + "vaga, usuário ou tipo de usuário.";

            case 1062: 
                String chave = texto.contains("for key") ? texto.substring(texto.indexOf("for key")) : texto;
                if (chave.contains("numero"))  return "Já existe uma vaga com este número.";
                if (chave.contains("cpf"))     return "Já existe um cliente com este CPF.";
                if (chave.contains("placa"))   return "Já existe um veículo com esta placa.";
                if (chave.contains("email"))   return "Já existe um usuário com este email.";
                if (chave.contains("primary")) return "Já existe um registro com este Id.";
                return "Já existe um registro com estes dados.";

            case 1406: 
                return "Algum campo tem mais caracteres do que o permitido.";

            default:
                return "Não foi possível concluir a operação.";
        }
    }
}
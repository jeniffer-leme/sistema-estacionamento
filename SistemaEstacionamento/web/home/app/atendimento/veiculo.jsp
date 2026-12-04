<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="model.Veiculo" %>
<%@page import="model.VeiculoDAO" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Veiculo</title>
    </head>
    <body>
        
        <% 
            ArrayList<Veiculo> lista = new VeiculoDAO().getAll();
        %>
        
        <%@include file="/home/app/modulos.jsp"%>
        
        <h1>Veiculo</h1>
        
        <table>
            
            <tr>
                <th>Id</th>
                <th>Placa</th>
                <th>Modelo</th>                
                <th>Cor</th>
                <th>Tipo</th>
                <th>Cliente Id</th>
                
                <th></th>
                <th></th>
            </tr>
            
            <% for( Veiculo ve : lista ) { %>
                <tr>
                    
                    <td><%= ve.getId() %></td>
                    <td><%= ve.getPlaca()%></td>
                    
                    <td><%= ve.getModelo()!= null ? ve.getModelo(): "-" %></td>
                    <td><%= ve.getCor()!= null ? ve.getCor(): "-" %></td>
                    
                    <td><%= ve.getTipo()%></td>
                    <td><%= ve.getClienteId()%></td>
                    
                    <td><a href="/estcionamento/home/app/atendimento/veiculo_form.jsp?id=<%= ve.getId() %>">Alterar</a></td>
                    
                    <td><a href="/estcionamento/home?task=veiculo&action=delete&id=<%= ve.getId()%>" onclick="return confirm('Deseja realmente excluir Convênio <%= ve.getId() %> ')" >Excluir</a></td>
                    
                </tr>
            <% } %>
            
        </table>
            
        <button onclick="window.location.href='/estcionamento/home/app/atendimento/veiculo_form.jsp'">Adicionar</button>
        
    </body>
</html>

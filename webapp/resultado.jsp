<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Cultivo registrado - LiveTheFe</title>
</head>
<body>
    <h1>LiveTheFe - Cultivo registrado</h1>

    <p>Estos son los datos del cultivo que acaba de registrar:</p>

    <table border="1" cellpadding="5">
        <tr>
            <th>Nombre</th>
            <th>Fecha de inicio</th>
            <th>Estado</th>
            <th>Observaciones</th>
        </tr>
        <tr>
            <td><%= request.getAttribute("nombre") %></td>
            <td><%= request.getAttribute("fechaInicio") %></td>
            <td><%= request.getAttribute("estado") %></td>
            <td><%= request.getAttribute("observaciones") %></td>
        </tr>
    </table>

    <br>
    <a href="index.jsp">Registrar otro cultivo</a>
</body>
</html>

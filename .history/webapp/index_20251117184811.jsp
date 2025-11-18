<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registro de Cultivo - LiveTheFe</title>
</head>
<body>
    <h1>LiveTheFe - Registro de Cultivos</h1>
    <p>Ingrese la información del cultivo para registrarlo en el sistema.</p>

    <!-- Formulario HTML que envía los datos al servlet -->
    <form action="cultivo" method="post">
        <label>Nombre del cultivo:</label><br>
        <input type="text" name="nombre" required><br><br>

        <label>Fecha de inicio (YYYY-MM-DD):</label><br>
        <input type="date" name="fechaInicio" required><br><br>

        <label>Estado:</label><br>
        <select name="estado">
            <option value="Activo">Activo</option>
            <option value="En pausa">En pausa</option>
            <option value="Finalizado">Finalizado</option>
        </select><br><br>

        <label>Observaciones:</label><br>
        <textarea name="observaciones" rows="3" cols="30"></textarea><br><br>

        <button type="submit">Registrar cultivo</button>
    </form>

    <hr>
    <!-- Enlace para probar el método GET del servlet -->
    <p>
        <a href="cultivo">Volver a cargar el formulario (método GET)</a>
    </p>
</body>
</html>

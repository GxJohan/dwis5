<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Datos del Estudiante</title>
    <meta charset="UTF-8">
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
        }
        .resultado {
            background-color: #f8f9fa;
            border: 1px solid #dee2e6;
            border-radius: 4px;
            padding: 20px;
            margin-bottom: 20px;
        }
        .campo {
            margin-bottom: 10px;
            padding: 8px;
            border-bottom: 1px solid #eee;
        }
        .etiqueta {
            font-weight: bold;
            color: #495057;
            display: inline-block;
            width: 120px;
        }
        .valor {
            color: #212529;
        }
        .boton {
            background-color: #6c757d;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 4px;
            display: inline-block;
            margin-top: 15px;
        }
        .boton:hover {
            background-color: #545b62;
        }
        h1 {
            color: #28a745;
        }
    </style>
</head>
<body>
    <h1>✓ Registro Exitoso</h1>
    
    <div class="resultado">
        <h3>Datos del Estudiante:</h3>
        
        <div class="campo">
            <span class="etiqueta">Nombre:</span>
            <span class="valor"><%= request.getAttribute("nombre") %></span>
        </div>
        
        <div class="campo">
            <span class="etiqueta">Apellido:</span>
            <span class="valor"><%= request.getAttribute("apellido") %></span>
        </div>
        
        <div class="campo">
            <span class="etiqueta">Email:</span>
            <span class="valor"><%= request.getAttribute("email") %></span>
        </div>
        
        <div class="campo">
            <span class="etiqueta">Edad:</span>
            <span class="valor"><%= request.getAttribute("edad") %> años</span>
        </div>
        
        <div class="campo">
            <span class="etiqueta">Carrera:</span>
            <span class="valor"><%= request.getAttribute("carrera") %></span>
        </div>
        
        <div class="campo">
            <span class="etiqueta">Comentarios:</span>
            <span class="valor"><%= request.getAttribute("comentarios") %></span>
        </div>
    </div>
    
    <a href="<%= request.getContextPath() %>/" class="boton">← Volver al Formulario</a>
</body>
</html>
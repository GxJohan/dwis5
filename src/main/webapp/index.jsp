<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Formulario de Estudiante</title>
    <meta charset="UTF-8">
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input, select, textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        button {
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #0056b3;
        }
        .error {
            color: red;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <h1>Registro de Estudiante</h1>
    
    <% if (request.getAttribute("errores") != null) { %>
        <div class="error">
            <p>Por favor corrige los siguientes errores:</p>
            <ul>
                <%= request.getAttribute("errores") %>
            </ul>
        </div>
    <% } %>
    
    <form action="procesar" method="post">
        <div class="form-group">
            <label for="nombre">Nombre:</label>
            <input type="text" id="nombre" name="nombre" 
                   value="<%= request.getParameter("nombre") != null ? request.getParameter("nombre") : "" %>">
        </div>
        
        <div class="form-group">
            <label for="apellido">Apellido:</label>
            <input type="text" id="apellido" name="apellido"
                   value="<%= request.getParameter("apellido") != null ? request.getParameter("apellido") : "" %>">
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email"
                   value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>">
        </div>
        
        <div class="form-group">
            <label for="edad">Edad:</label>
            <input type="number" id="edad" name="edad" min="16" max="100"
                   value="<%= request.getParameter("edad") != null ? request.getParameter("edad") : "" %>">
        </div>
        
        <div class="form-group">
            <label for="carrera">Carrera:</label>
            <select id="carrera" name="carrera">
                <option value="">Selecciona una carrera</option>
                <option value="Informatica" <%= "Informatica".equals(request.getParameter("carrera")) ? "selected" : "" %>>Informática</option>
                <option value="Administracion" <%= "Administracion".equals(request.getParameter("carrera")) ? "selected" : "" %>>Administración</option>
                <option value="Ingenieria" <%= "Ingenieria".equals(request.getParameter("carrera")) ? "selected" : "" %>>Ingeniería</option>
                <option value="Medicina" <%= "Medicina".equals(request.getParameter("carrera")) ? "selected" : "" %>>Medicina</option>
            </select>
        </div>
        
        <div class="form-group">
            <label for="comentarios">Comentarios:</label>
            <textarea id="comentarios" name="comentarios" rows="4"><%= request.getParameter("comentarios") != null ? request.getParameter("comentarios") : "" %></textarea>
        </div>
        
        <button type="submit">Enviar Datos</button>
    </form>
</body>
</html>
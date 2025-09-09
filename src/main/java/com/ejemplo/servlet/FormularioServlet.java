package com.ejemplo.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class FormularioServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        String nombre = request.getParameter("nombre");
        String apellido = request.getParameter("apellido");
        String email = request.getParameter("email");
        String edadStr = request.getParameter("edad");
        String carrera = request.getParameter("carrera");
        String comentarios = request.getParameter("comentarios");
        
        List<String> errores = new ArrayList<>();
        
        if (nombre == null || nombre.trim().isEmpty()) {
            errores.add("El nombre es obligatorio");
        } else if (nombre.trim().length() < 2) {
            errores.add("El nombre debe tener al menos 2 caracteres");
        }
        
        if (apellido == null || apellido.trim().isEmpty()) {
            errores.add("El apellido es obligatorio");
        }
        
        if (email == null || email.trim().isEmpty()) {
            errores.add("El email es obligatorio");
        } else if (!email.contains("@") || !email.contains(".")) {
            errores.add("El formato del email no es válido");
        }
        
        Integer edad = null;
        if (edadStr == null || edadStr.trim().isEmpty()) {
            errores.add("La edad es obligatoria");
        } else {
            try {
                edad = Integer.parseInt(edadStr);
                if (edad < 16 || edad > 100) {
                    errores.add("La edad debe estar entre 16 y 100 años");
                }
            } catch (NumberFormatException e) {
                errores.add("La edad debe ser un número válido");
            }
        }
        
        if (carrera == null || carrera.trim().isEmpty()) {
            errores.add("Debes seleccionar una carrera");
        }
        
        if (!errores.isEmpty()) {
            StringBuilder errorHtml = new StringBuilder();
            for (String error : errores) {
                errorHtml.append("<li>").append(error).append("</li>");
            }
            request.setAttribute("errores", errorHtml.toString());
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }
        
        request.setAttribute("nombre", nombre);
        request.setAttribute("apellido", apellido);
        request.setAttribute("email", email);
        request.setAttribute("edad", edad);
        request.setAttribute("carrera", carrera);
        request.setAttribute("comentarios", comentarios != null ? comentarios : "Sin comentarios");
        
        request.getRequestDispatcher("/resultado.jsp").forward(request, response);
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/");
    }
}
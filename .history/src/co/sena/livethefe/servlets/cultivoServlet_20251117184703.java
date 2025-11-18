package co.sena.livethefe.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * Servlet para gestionar el registro de cultivos
 * del proyecto LiveTheFe.
 *
 * Este servlet recibe los datos enviados desde un formulario HTML
 * y los envía a una página JSP para mostrarlos.
 */
@WebServlet("/cultivo")
public class CultivoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Redirigir al JSP del formulario
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Leer los datos del formulario
        String nombre = request.getParameter("nombre");
        String fechaInicio = request.getParameter("fechaInicio");
        String estado = request.getParameter("estado");
        String observaciones = request.getParameter("observaciones");

        // En un caso real aquí podríamos guardar en BD
        // Por ahora solo enviamos los datos a la JSP de resultado

        request.setAttribute("nombre", nombre);
        request.setAttribute("fechaInicio", fechaInicio);
        request.setAttribute("estado", estado);
        request.setAttribute("observaciones", observaciones);

        // Redirigir a la página JSP que mostrará el resultado
        request.getRequestDispatcher("resultado.jsp").forward(request, response);
    }
}

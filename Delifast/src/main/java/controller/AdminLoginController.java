package controller;

import java.io.IOException;

import DAO.AdministradorDAO;
import DAO.AdministradorDAOImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import models.Administrador;

@WebServlet("/administrador/login")
public class AdminLoginController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    
        request.getRequestDispatcher("/administrador/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email").trim();
        String password = request.getParameter("password").trim();
        
        AdministradorDAO dao = new AdministradorDAOImpl();
        Administrador admin = dao.validar(email, password);

        if (admin != null) {
            
            HttpSession session = request.getSession(true);
            
            
            session.setAttribute("admin", admin); 
            
            System.out.println("Login EXITOSO. Objeto guardado en sesión."); 
            
            response.sendRedirect(request.getContextPath() + "/productos");
        } else {
            request.setAttribute("error", "Correo o contraseña incorrectos");
            request.getRequestDispatcher("/administrador/login.jsp").forward(request, response);
        }
    }
}
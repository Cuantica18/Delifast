package controller;

import java.io.IOException;
import java.util.List;

import DAO.OrdenDAO;
import DAO.OrdenDAOImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import models.Orden;

@WebServlet("/ordenes") 
public class OrdenController extends HttpServlet {
    private OrdenDAO ordenDao = new OrdenDAOImpl();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Orden> lista = ordenDao.listarTodas();
        request.setAttribute("listaPedidos", lista); 
        request.getRequestDispatcher("/administrador/ordenes/orden.jsp").forward(request, response);
    }
}
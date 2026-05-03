package controller;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

import DAO.ProductoDAO;
import DAO.ProductoDAOImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.CarritoItem;

@WebServlet("/carrito")
public class CarritoController extends HttpServlet {

    ProductoDAO dao = new ProductoDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        
        
        Map<Integer, CarritoItem> carrito = (Map<Integer, CarritoItem>) session.getAttribute("carrito");
        if (carrito == null) {
            carrito = new HashMap<>();
        }

        String accion = request.getParameter("accion");
        String idStr = request.getParameter("id");

        if (idStr != null) {
            int id = Integer.parseInt(idStr);

            
            if ("agregar".equals(accion)) {
                CarritoItem item = carrito.get(id);
                if (item == null) {
                    item = dao.obtenerPorId(id);
                    if (item != null) {
                        item.setCantidad(1);
                        carrito.put(id, item);
                    }
                } else {
                    item.aumentarCantidad();
                }
            } 
            
            
            else if ("actualizar".equals(accion)) {
                int nuevaCant = Integer.parseInt(request.getParameter("cantidad"));
                CarritoItem item = carrito.get(id);
                if (item != null && nuevaCant > 0) {
                    item.setCantidad(nuevaCant);
                }
            } 
            
           
            else if ("eliminar".equals(accion)) {
                carrito.remove(id);
            }
        }

    
        double totalGral = calcularTotal(carrito);
        session.setAttribute("totalPedido", totalGral);
        session.setAttribute("carrito", carrito);

       
        String referer = request.getHeader("referer");
        if (referer != null && referer.contains("carrito.jsp")) {
            response.sendRedirect("carrito.jsp");
        } else {
            response.sendRedirect("menu.jsp");
        }
    }

    private double calcularTotal(Map<Integer, CarritoItem> carrito) {
        double total = 0;
        if (carrito != null) {
            for (CarritoItem item : carrito.values()) {
                total += item.getTotal(); 
            }
        }
        return total;
    }

}
package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Map;

import DAO.OrdenDAO;
import DAO.OrdenDAOImpl;
import DAO.ProductoDAO;
import DAO.ProductoDAOImpl;
import models.CarritoItem;

@WebServlet("/pedido")
public class PedidoController extends HttpServlet {

    private OrdenDAO ordenDao = new OrdenDAOImpl();
    private ProductoDAO productoDao = new ProductoDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if ("confirmar".equals(accion)) {

            HttpSession session = request.getSession();

           
            Map<Integer, CarritoItem> carrito =
                    (Map<Integer, CarritoItem>) session.getAttribute("carrito");

            
            if (carrito == null || carrito.isEmpty()) {
                session.setAttribute("mensaje", "El carrito está vacío");
                response.sendRedirect("carrito.jsp");
                return;
            }

            for (CarritoItem item : carrito.values()) {

                // Obtenemos producto real
                var producto = productoDao.obtenerProducto(item.getId());

                if (producto == null || producto.getStock() < item.getCantidad()) {
                    session.setAttribute("mensaje",
                            "Stock insuficiente para: " + item.getNombre());

                    response.sendRedirect("pedido.jsp");
                    return;
                }
            }

          
            for (CarritoItem item : carrito.values()) {
                productoDao.reducirStock(item.getId(), item.getCantidad());
            }

            
            Double total = (Double) session.getAttribute("totalPedido");
            if (total == null) total = 0.0;
            ordenDao.insertarPedido(total);
            session.removeAttribute("carrito");
            session.removeAttribute("totalPedido");
            session.setAttribute("mensaje", "Compra realizada con éxito");
            response.sendRedirect("pedido.jsp");
        }
    }
}
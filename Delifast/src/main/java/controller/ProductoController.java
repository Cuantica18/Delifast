package controller;


import DAO.ProductoDAO;
import DAO.ProductoDAOImpl;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import models.Producto;

import java.io.IOException;
import java.util.List;

@WebServlet("/productos")
public class ProductoController extends HttpServlet {

    private ProductoDAO dao = new ProductoDAOImpl();
    

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    	
        String accion = request.getParameter("accion");


        if ("editar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("editProductoId", id);
        }

       
        List<Producto> lista = dao.listar();
        request.setAttribute("listaProductos", lista);

        request.getRequestDispatcher("/administrador/productos/productos.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        
        if ("actualizar".equals(accion)) {

            Producto p = new Producto();
            p.setProductoId(Integer.parseInt(request.getParameter("id")));
            p.setNombre(request.getParameter("nombre"));
            p.setPrecio(Double.parseDouble(request.getParameter("precio")));
            p.setStock(Integer.parseInt(request.getParameter("stock")));

            dao.actualizar(p);
        }

        
        else if ("guardar".equals(accion)) {
            Producto p = new Producto();
            p.setNombre(request.getParameter("nombre"));
            p.setPrecio(Double.parseDouble(request.getParameter("precio")));
            p.setStock(Integer.parseInt(request.getParameter("stock")));
            p.setImagen(request.getParameter("imagen"));
            p.setCategoria(request.getParameter("categoria"));

            dao.insertar(p);
        }

       
        else if ("eliminar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.eliminar(id);
        }
        
        else if ("comprar".equals(accion)) {

            int id = Integer.parseInt(request.getParameter("id"));
            int cantidad = Integer.parseInt(request.getParameter("cantidad"));

            boolean ok = dao.reducirStock(id, cantidad);

            if (!ok) {
                request.setAttribute("mensaje", "Stock insuficiente");

                List<Producto> lista = dao.listar();
                request.setAttribute("listaProductos", lista);

                request.getRequestDispatcher("/administrador/productos/productos.jsp")
                       .forward(request, response);
                return; 
            }
            response.sendRedirect("productos");
            return;
        }
        
        response.sendRedirect(request.getContextPath() + "/productos");
    }
}
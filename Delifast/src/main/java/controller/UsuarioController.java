package controller;

import java.io.IOException;
import java.util.List;

import DAO.UsuarioDAO;
import DAO.UsuarioDAOImpl;
import models.Administrador;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/usuarios")
public class UsuarioController extends HttpServlet {

    private UsuarioDAO dao = new UsuarioDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        try {
            if (accion.equals("editar")) {
                
                int id = Integer.parseInt(request.getParameter("id"));
                Administrador admin = dao.obtenerPorId(id);
                request.setAttribute("adminEdit", admin);
            }
            else if (accion.equals("eliminar")) {
                int id = Integer.parseInt(request.getParameter("id"));

                dao.eliminar(id);
                request.getSession().setAttribute("mensaje", "Usuario eliminado correctamente");

                response.sendRedirect("usuarios");
                return; 
            }
            
            List<Administrador> lista = dao.listar();
            request.setAttribute("listaUsuarios", lista);

           
            request.getRequestDispatcher("administrador/usuarios/usuarios.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error en el controlador");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8"); 
        String accion = request.getParameter("accion");
        Administrador a = new Administrador();
       
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            a.setId(Integer.parseInt(idStr));
        }

       
        a.setNombre(request.getParameter("nombre"));
        a.setEmail(request.getParameter("email"));
        a.setPassword(request.getParameter("password"));

        try {
        	if ("guardar".equals(accion)) {
        	    dao.insertar(a);
        	    request.getSession().setAttribute("mensaje", "Usuario creado correctamente");
        	} 
        	else if ("actualizar".equals(accion)) {
        	    dao.actualizar(a);
        	    request.getSession().setAttribute("mensaje", "Usuario actualizado correctamente");
        	}
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        
        response.sendRedirect("usuarios");
    }
}
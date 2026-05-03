package controller;

import java.io.IOException;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/contacto")
public class ContactoController extends HttpServlet{
	
	@Override
	protected void doGet (HttpServletRequest request ,HttpServletResponse response) throws ServletException, IOException {
		Double total = (Double) request.getSession().getAttribute("total");

		if (total == null) {
		    total = 0.0;
		}
		request.getSession().setAttribute("total", total);
			request.getRequestDispatcher("/contacto.jsp").forward(request, response);
	}
	
}

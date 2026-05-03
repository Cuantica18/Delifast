<%@page import="models.CarritoItem"%>
<%@page import="java.util.Map"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<jsp:include page="layout/head.jsp" />
<%@ include file="/layout/navbar.jsp" %>

<section class="menu py-5" id="menu">
    <div class="container">

        <div class="text-center mb-5">
            <h1 class="fw-bold display-6" style="color: #e83e8c;">Nuestro Menú</h1>
            <p class="text-muted">Selecciona tus favoritos y confirma tu pedido.</p>
        </div>

        <ul class="nav nav-pills justify-content-center gap-2 mb-5">
            <li class="nav-item"><button class="nav-link active" data-bs-toggle="pill">Todos</button></li>
        </ul>

        <div class="row g-4">

            <div class="col-sm-6 col-lg-3">
                <div class="card text-center shadow-sm h-100">
                    <img src="${pageContext.request.contextPath}/img/Alitas1.png" class="card-img-top" style="height:200px;object-fit:cover;">
                    <div class="card-body d-flex flex-column">
                        <h5 class="fw-bold">Alitas Andinas</h5>
                        <p class="text-success fw-bold">S/ 18.00</p>
                        <form action="carrito" method="post" class="mt-auto">
                            <input type="hidden" name="id" value="1">
                            <input type="hidden" name="accion" value="agregar">
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="bi bi-plus-lg"></i> Añadir
                            </button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-sm-6 col-lg-3">
                <div class="card text-center shadow-sm h-100">
                    <img src="${pageContext.request.contextPath}/img/plato2.jpg" class="card-img-top" style="height:200px;object-fit:cover;">
                    <div class="card-body d-flex flex-column">
                        <h5 class="fw-bold">Hamburguesa Clásica</h5>
                        <p class="text-success fw-bold">S/ 6.00</p>
                        <form action="carrito" method="post" class="mt-auto">
                            <input type="hidden" name="id" value="2">
                            <input type="hidden" name="accion" value="agregar">
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="bi bi-plus-lg"></i> Añadir
                            </button>
                        </form>
                    </div>
                </div>
   	            </div>
	               <div class="col-sm-6 col-lg-3">
	                <div class="card text-center shadow-sm h-100">
	                    <img src="${pageContext.request.contextPath}/img/chilaquiles.jpg" class="card-img-top" style="height:200px;object-fit:cover;">
	                    <div class="card-body d-flex flex-column">
	                        <h5 class="fw-bold">Chilaquiles</h5>
	                        <p class="text-success fw-bold">S/ 15.00</p>
	                        <form action="carrito" method="post" class="mt-auto">
	                            <input type="hidden" name="id" value="3">
	                            <input type="hidden" name="accion" value="agregar">
	                            <button type="submit" class="btn btn-primary w-100">
	                                <i class="bi bi-plus-lg"></i> Añadir
	                            </button>
	                        </form>
	                    </div>
	                </div>
	            </div>
	            
	           <div class="col-sm-6 col-lg-3">
                <div class="card text-center shadow-sm h-100">
                    <img src="${pageContext.request.contextPath}/img/browni.jpg" class="card-img-top" style="height:200px;object-fit:cover;">
                    <div class="card-body d-flex flex-column">
                        <h5 class="fw-bold">Brownie Fudge</h5>
                        <p class="text-success fw-bold">S/ 8.00</p>
                        <form action="carrito" method="post" class="mt-auto">
                            <input type="hidden" name="id" value="10">
                            <input type="hidden" name="accion" value="agregar">
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="bi bi-plus-lg"></i> Añadir
                            </button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-sm-6 col-lg-3">
                <div class="card text-center shadow-sm h-100">
                    <img src="${pageContext.request.contextPath}/img/postre1.jpg" class="card-img-top" style="height:200px;object-fit:cover;">
                    <div class="card-body d-flex flex-column">
                        <h5 class="fw-bold">Ensalada de Frutas</h5>
                        <p class="text-success fw-bold">S/ 10.00</p>
                        <form action="carrito" method="post" class="mt-auto">
                            <input type="hidden" name="id" value="11">
                            <input type="hidden" name="accion" value="agregar">
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="bi bi-plus-lg"></i> Añadir
                            </button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-sm-6 col-lg-3">
                <div class="card text-center shadow-sm h-100">
                    <img src="${pageContext.request.contextPath}/img/bebida1.jpg" class="card-img-top" style="height:200px;object-fit:cover;">
                    <div class="card-body d-flex flex-column">
                        <h5 class="fw-bold">Agua Mineral</h5>
                        <p class="text-success fw-bold">S/ 2.50</p>
                        <form action="carrito" method="post" class="mt-auto">
                            <input type="hidden" name="id" value="20">
                            <input type="hidden" name="accion" value="agregar">
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="bi bi-plus-lg"></i> Añadir
                            </button>
                        </form>
                    </div>
                </div>
            </div>
			
			   <div class="col-sm-6 col-lg-3">
                <div class="card text-center shadow-sm h-100">
                    <img src="${pageContext.request.contextPath}/img/Gaseosas.png" class="card-img-top" style="height:200px;object-fit:cover;">
                    <div class="card-body d-flex flex-column">
                        <h5 class="fw-bold">Gaseosas</h5>
                        <p class="text-success fw-bold">S/ 4.00</p>
                        <form action="carrito" method="post" class="mt-auto">
                            <input type="hidden" name="id" value="21">
                            <input type="hidden" name="accion" value="agregar">
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="bi bi-plus-lg"></i> Añadir
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        		

        <div class="mt-5 pt-4 border-top">
            <div class="row justify-content-center">
                <div class="col-md-8">
                    <div class="card shadow-sm border-0">
                        <div class="card-header bg-dark text-white">
                            <h5 class="mb-0"><i class="bi bi-bag-check"></i> Resumen del Pedido Actual</h5>
                        </div>
                        <div class="card-body">
                            <table class="table table-hover">
                                <thead class="table-light">
                                    <tr>
                                        <th>Producto</th>
                                        <th class="text-center">Cant.</th>
                                        <th class="text-end">Subtotal</th>
                                    </tr>
                                </thead>
                                <tbody>
                                <%
                                Map<Integer, CarritoItem> carrito = (Map<Integer, CarritoItem>) session.getAttribute("carrito");
                                double totalGral = 0;
                                if (carrito != null && !carrito.isEmpty()) {
                                    for (CarritoItem item : carrito.values()) {
                                        totalGral += item.getTotal();
                                %>
                                    <tr>
                                        <td><%= item.getNombre() %></td>
                                        <td class="text-center"><span class="badge bg-primary">x<%= item.getCantidad() %></span></td>
                                        <td class="text-end">S/ <%= String.format("%.2f", item.getTotal()) %></td>
                                    </tr>
                                <% 
                                    }
                                } else { 
                                %>
                                    <tr><td colspan="3" class="text-center text-muted py-3">Carrito vacío</td></tr>
                                <% } %>
                                </tbody>
                            </table>
                            <div class="d-flex justify-content-between align-items-center mt-3">
                                <h4 class="mb-0">Total: <span class="text-success">S/ <%= String.format("%.2f", totalGral) %></span></h4>
                                <a href="${pageContext.request.contextPath}/carrito.jsp" class="btn btn-success btn-lg">
                                    <i class="bi bi-cart-fill"></i> Ver mi Carrito
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

    </div>
</section>

<jsp:include page="layout/footer.jsp" />
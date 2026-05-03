<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="models.CarritoItem, java.util.Map" %>

<jsp:include page="layout/head.jsp" />
<%@ include file="/layout/navbar.jsp" %>


<c:remove var="mensaje" scope="session"/>
<div class="container mt-5">
    <h2 class="mb-4">Mi Carrito de Compras</h2>
    
    <table class="table table-hover align-middle">
        <thead class="table-light">
            <tr>
                <th>Producto</th>
                <th class="text-center">Precio</th>
                <th class="text-center" style="width: 150px;">Cantidad</th>
                <th class="text-center">Subtotal</th>
                <th class="text-end">Acción</th>
            </tr>
        </thead>
        <tbody>
            <c:set var="totalGral" value="0" scope="session" />
            
            <c:forEach var="item" items="${sessionScope.carrito.values()}">
                <tr>
                    <td><strong>${item.nombre}</strong></td>
                    <td class="text-center">S/ ${item.precio}</td>
                    <td class="text-center">
                        <form action="carrito" method="post" class="d-flex justify-content-center">
                            <input type="hidden" name="id" value="${item.id}">
                            <input type="hidden" name="accion" value="actualizar">
                            <input type="number" name="cantidad" value="${item.cantidad}" min="1" class="form-control form-control-sm w-50 me-2">
                            <button type="submit" class="btn btn-sm btn-primary" title="Actualizar cantidad">
                                <i class="bi bi-arrow-clockwise"></i>
                            </button>
                        </form>
                    </td>
                    <td class="text-center fw-bold">S/ ${item.total}</td>
                    <td class="text-end">
                        <form action="carrito" method="post">
                            <input type="hidden" name="id" value="${item.id}">
                            <input type="hidden" name="accion" value="eliminar">
                            <button type="submit" class="btn btn-outline-danger btn-sm">
                                <i class="bi bi-trash"></i>
                            </button>
                        </form>
                    </td>
                </tr>
                <c:set var="totalGral" value="${totalGral + item.total}" scope="session" />
            </c:forEach>
        </tbody>
    </table>

    <div class="row mt-4">
        <div class="col-md-6">
            <a href="menu" class="btn btn-outline-secondary">
                <i class="bi bi-cart-plus"></i> Seguir Comprando
            </a>
        </div>
        <div class="col-md-6 text-end">
            <h3>Total General: 
                <span class="text-success">
                    S/ <fmt:formatNumber value="${totalGral}" minFractionDigits="2" maxFractionDigits="2"/>
                </span>
            </h3>
            <c:set var="totalPedido" value="${totalGral}" scope="session" />
            <br>
            <a href="pedido.jsp" class="btn btn-success btn-lg"> Datos de Envío</a>
        </div>
    </div>
</div>

<%@ include file="/layout/footer.jsp" %>
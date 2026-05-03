<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="models.CarritoItem, java.util.Map" %>

<jsp:include page="layout/head.jsp" />
<%@ include file="/layout/navbar.jsp" %>

<c:if test="${not empty sessionScope.mensaje}">
    <script>

        let mensaje = '${sessionScope.mensaje}';
        let esError = mensaje.includes("Stock");

        Swal.fire({
            icon: esError ? 'error' : 'success',
            title: 'Mensaje',
            text: mensaje,
            confirmButtonText: 'Aceptar'
        }).then((result) => {
            if (result.isConfirmed) {
                if (esError) {
                    window.location.href = '${pageContext.request.contextPath}/carrito.jsp';
                } else {
                    window.location.href = '${pageContext.request.contextPath}/menu.jsp';
                }
            }
        });

    </script>
</c:if>

<c:remove var="mensaje" scope="session"/>


<div class="container mt-5">
    <div class="card shadow col-md-6 mx-auto">
        <div class="card-header bg-dark text-white text-center">
            <h4>Confirmar Mi Pedido</h4>
        </div>
        <div class="card-body">
            <form action="pedido" method="post">
                <input type="hidden" name="accion" value="confirmar">
                
                <div class="mb-3">
                    <label class="form-label fw-bold">Nombre del Cliente:</label>
                    <input type="text" name="txtCliente" class="form-control" placeholder="Escribe tu nombre aquí" required>
                </div>

                <div class="alert alert-info">
                    <strong>Total a pagar: S/ ${sessionScope.totalPedido}</strong>
                </div>

                <button type="submit" class="btn btn-success w-100 btn-lg">
                    <i class="bi bi-check-all"></i> CONFIRMAR Y GUARDAR PEDIDO
                </button>
            </form>
        </div>
    </div>
</div>
<jsp:include page="layout/footer.jsp" />
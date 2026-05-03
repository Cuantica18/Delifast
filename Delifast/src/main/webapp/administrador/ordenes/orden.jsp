<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="../../layout/head.jsp" />
<%@ include file="../../layout/navbar.jsp" %>
<div class="container py-5">
    
    <div class="row mb-4 align-items-center">
        <div class="col-md-6">
            <h2 class="display-6 fw-bold text-dark">
                <i class="bi bi-receipt text-primary me-2"></i>Historial de Ventas
            </h2>
            <p class="text-muted">Gestión y monitoreo de pedidos realizados.</p>
        </div>
        <div class="col-md-6 text-md-end">
            <div class="card d-inline-block border-0 shadow-sm px-4 py-2">
                <span class="text-uppercase small fw-bold text-muted d-block">Total de Órdenes</span>
                <span class="h4 fw-bold text-primary mb-0">${listaPedidos.size()}</span>
            </div>
        </div>
    </div>

    <div class="card border-0 shadow-sm">
        <div class="card-header bg-white py-3">
            <div class="row align-items-center">
                <div class="col">
                    <h5 class="mb-0 fw-bold">Listado de Pedidos</h5>
                </div>
            </div>
        </div>
        
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light">
                    <tr>
                        <th class="py-3 px-4"># ID</th>
                        <th class="py-3">Fecha de Registro</th>
                        <th class="py-3 text-center">Importe Total</th>
                        <th class="py-3 text-end px-4">Operaciones</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="o" items="${listaPedidos}">
                        <tr>
                            <td class="px-4">
                                <span class="badge bg-secondary-subtle text-secondary fw-bold">
                                    ORD-${o.id}
                                </span>
                            </td>
                            <td>
                                <div class="d-flex align-items-center">
                                    <i class="bi bi-clock-history me-2 text-primary"></i>
                                    <span>${o.fecha}</span>
                                </div>
                            </td>
                            <td class="text-center">
                                <span class="fw-bold text-dark fs-5">S/ ${o.total}</span>
                            </td>
                            <td class="text-end px-4">
                                <div class="btn-group shadow-sm">
                                    <a href="pedidos?accion=detalle&id=${o.id}" class="btn btn-white border btn-sm" title="Ver Detalles">
                                        <i class="bi bi-search text-primary"></i>
                                    </a>
                                    <button onclick="window.print()" class="btn btn-white border btn-sm" title="Imprimir Comprobante">
                                        <i class="bi bi-printer text-dark"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>

                    <%-- Mensaje si la lista está vacía --%>
                    <c:if test="${empty listaPedidos}">
                        <tr>
                            <td colspan="4" class="text-center py-5">
                                <div class="py-4">
                                    <i class="bi bi-clipboard-x display-1 text-body-tertiary"></i>
                                    <p class="mt-3 fs-5 text-muted">No se encontraron registros en la base de datos.</p>
                                </div>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
        
        <div class="card-footer bg-white py-3 border-0">
            <nav aria-label="Navegación de tabla">
                <ul class="pagination pagination-sm mb-0 justify-content-center">
                    <li class="page-item disabled"><a class="page-link" href="#">Anterior</a></li>
                    <li class="page-item active"><a class="page-link" href="#">1</a></li>
                    <li class="page-item"><a class="page-link" href="#">Siguiente</a></li>
                </ul>
            </nav>
        </div>
    </div>

    <div class="mt-4">
        <a href="${pageContext.request.contextPath}/productos" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left-circle me-2"></i>Regresar al Inventario
        </a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
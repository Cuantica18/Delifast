<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="../../layout/head.jsp" />
<%@ include file="../../layout/navbar.jsp" %>

<c:if test="${not empty mensaje}">
    <script>
        Swal.fire({
            icon: 'error',
            title: 'Error',
            text: '${mensaje}'
        });
    </script>
</c:if>
<div class="container mt-5">

    <h2 class="mb-4">Panel de Inventario y Pedidos</h2>
    
    <div class="card shadow-sm">
        <table class="table table-hover align-middle mb-0">
            <thead class="table-dark">
                <tr>
                    <th>Producto</th>
                    <th>Precio</th>
                    <th class="text-center">Stock Físico</th> 
                    <th class="text-center">Ventas Totales</th> 
                    <th class="text-center">Estado</th>
                    <th class="text-center">Acciones</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="p" items="${listaProductos}">
				<tr>

				<c:choose>
				
				<c:when test="${editProductoId == p.productoId}">
				<form action="productos" method="post">
				    <input type="hidden" name="accion" value="actualizar">
				    <input type="hidden" name="id" value="${p.productoId}">
				
				    <td><input type="text" name="nombre" value="${p.nombre}" class="form-control"></td>
				    <td><input type="number" step="0.01" name="precio" value="${p.precio}" class="form-control"></td>
				    <td><input type="number" name="stock" value="${p.stock}" class="form-control"></td>
				
				    <td>${p.vendidos}</td>
				
				    <td><span class="badge bg-warning">Editando</span></td>
				
				    <td>
				        <button class="btn btn-success btn-sm">Guardar</button>
				        <a href="productos" class="btn btn-secondary btn-sm">Cancelar</a>
				    </td>
				</form>
				</c:when>
				
				<c:otherwise>
				    <td>${p.nombre}</td>
				    <td>${p.precio}</td>
				    <td>${p.stock}</td>
				    <td>${p.vendidos}</td>
				
				    <td>
				        <c:choose>
				            <c:when test="${p.stock > 0}">
				                <span class="badge bg-success">En Stock</span>
				            </c:when>
				            <c:otherwise>
				                <span class="badge bg-danger">Agotado</span>
				            </c:otherwise>
				        </c:choose>
				    </td>
				
				    <td>
				        <a href="productos?accion=editar&id=${p.productoId}" class="btn btn-warning btn-sm">
				            ✏️
				        </a>
				    </td>
				</c:otherwise>
				
				</c:choose>
				
				</tr>
				</c:forEach>
            </tbody>
        </table>
    </div>
</div> 

<div class="mb-5"></div>

<jsp:include page="../../layout/footer.jsp" />
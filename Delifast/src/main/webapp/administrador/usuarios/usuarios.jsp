<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="../../layout/head.jsp" />
<%@ include file="../../layout/navbar.jsp" %>

<c:if test="${not empty sessionScope.mensaje}">
    <script>
        document.addEventListener("DOMContentLoaded", function() {

            let mensaje = '${sessionScope.mensaje}';

            let icono = 'success';

            if (mensaje.includes("eliminado")) {
                icono = 'warning';
            }

            Swal.fire({
                icon: icono,
                title: 'Sistema',
                text: mensaje,
                confirmButtonText: 'OK'
            });

        });
    </script>
</c:if>

<c:remove var="mensaje" scope="session"/>
<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2><i class="bi bi-people"></i> Gestión de Administradores</h2>
        <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalUsuario" onclick="limpiarFormulario()">
            <i class="bi bi-person-plus"></i> Crear Usuario
        </button>
    </div>

    <div class="row">
        <c:forEach var="u" items="${listaUsuarios}">
            <div class="col-md-4 mb-3">
                <div class="card border-start border-primary border-4 shadow-sm">
                    <div class="card-body">
                        <h5 class="card-title mb-1">${u.nombre}</h5>
                        <p class="text-muted small mb-3">${u.email}</p>
                        
                        <div class="d-flex justify-content-end gap-2">
                            <a href="usuarios?accion=editar&id=${u.id}" class="btn btn-outline-secondary btn-sm">
                                <i class="bi bi-pencil"></i> Editar
                            </a>
                            <a href="usuarios?accion=eliminar&id=${u.id}" 
                               class="btn btn-outline-danger btn-sm" 
                               onclick="return confirm('¿Estás seguro de eliminar a ${u.nombre}?')">
                                <i class="bi bi-trash"></i> Eliminar
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
        
        <c:if test="${empty listaUsuarios}">
            <div class="col-12">
                <div class="alert alert-info text-center">No hay administradores registrados.</div>
            </div>
        </c:if>
    </div>
</div>

<div class="modal fade" id="modalUsuario" tabindex="-1" aria-labelledby="modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <form action="usuarios" method="post" class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalLabel">
                    <c:choose>
                        <c:when test="${not empty adminEdit}">Editar Administrador</c:when>
                        <c:otherwise>Nuevo Administrador</c:otherwise>
                    </c:choose>
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            
            <div class="modal-body">
                <input type="hidden" name="id" value="${adminEdit.id}">
                <input type="hidden" name="accion" value="${not empty adminEdit ? 'actualizar' : 'guardar'}">

                <div class="mb-3">
                    <label class="form-label">Nombre Completo</label>
                    <input type="text" name="nombre" class="form-control" value="${adminEdit.nombre}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Correo Electrónico</label>
                    <input type="email" name="email" class="form-control" value="${adminEdit.email}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Contraseña</label>
                    <input type="password" name="password" class="form-control" 
                           placeholder="${not empty adminEdit ? 'Dejar en blanco para no cambiar' : ''}" 
                           ${empty adminEdit ? 'required' : ''} value="${adminEdit.password}">
                </div>
            </div>
            
            <div class="modal-footer">
                <a href="usuarios" class="btn btn-secondary">Cancelar</a>
                <button type="submit" class="btn btn-primary">
                    ${not empty adminEdit ? 'Actualizar Cambios' : 'Guardar Usuario'}
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    
    <c:if test="${not empty adminEdit}">
        window.onload = function() {
            var myModal = new bootstrap.Modal(document.getElementById('modalUsuario'));
            myModal.show();
        };
    </c:if>

    // Función para limpiar el formulario al dar clic en "Crear Nuevo"
    function limpiarFormulario() {
        if (!${not empty adminEdit}) {
            document.querySelector('#modalUsuario form').reset();
        }
    }
</script>

<jsp:include page="../../layout/footer.jsp" />
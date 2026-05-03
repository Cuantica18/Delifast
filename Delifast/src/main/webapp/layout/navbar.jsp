<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<nav class="navbar navbar-expand-sm navbar-light shadow-sm fixed-top bg-white">
    <div class="container">

        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/inicio">
            DeliFast
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav align-items-center">

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/inicio">Inicio</a>
                </li>
                
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/acerca">Acerca</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/especialidades">Especialidades</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/menu">Menú</a>
                </li>

                <li class="nav-item">
                   <a class="nav-link" href="${pageContext.request.contextPath}/contacto">Contacto</a>
                </li>

                <c:choose>
                    <%-- CORRECCIÓN: Se usa admin directamente o sessionScope.admin --%>
                    <c:when test="${not empty sessionScope.admin}">
                        <li class="nav-item dropdown ms-lg-3">
                            <a class="nav-link dropdown-toggle fw-bold text-primary" id="adminDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false" href="#">
                                <i class="bi bi-person-circle"></i> Hola, Admin
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end shadow border-0" aria-labelledby="adminDropdown">
                                <li>
                                    <a class="dropdown-item" href="${pageContext.request.contextPath}/productos">
                                        <i class=" me-2"></i> Gestionar Productos
                                    </a>
                                </li>
                                <li>
                                    <a class="dropdown-item" href="${pageContext.request.contextPath}/ordenes">
                                        <i class=" me-2"></i> Gestionar Pedidos 
                                    </a>
                                </li>
                                  <li>
                                    <a class="dropdown-item" href="${pageContext.request.contextPath}/usuarios">
                                        <i class=" me-2"></i> Gestionar Usuarios 
                                    </a>
                                </li>
                                <li><hr class="dropdown-divider"></li>
                                <li>
                                    <a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout">
                                        <i class="bi bi-box-arrow-right me-2"></i> Cerrar sesión
                                    </a>
                                </li>
                            </ul>
                        </li>
                    </c:when>

                    <c:otherwise>
                        <li class="nav-item ms-lg-3">
                            <a class="nav-link btn btn-outline-primary btn-sm px-3"
                               href="${pageContext.request.contextPath}/administrador/login">
                                Acceso Admin
                            </a>
                        </li>
                    </c:otherwise>
                </c:choose>

            </ul>
        </div>
    </div>
</nav>


<div class="mt-5 pt-4"></div>
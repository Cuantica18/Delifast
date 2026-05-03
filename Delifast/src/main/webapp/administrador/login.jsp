<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="../layout/head.jsp" />

<div class="container vh-100 d-flex align-items-center justify-content-center">
    <div class="card login-card p-4 shadow" style="width: 100%; max-width: 400px;">
        <div class="card-body">

            <div class="text-center mb-4">
                <h2 class="fw-bold text-dark">DeliFast</h2>
                <p class="text-muted mb-0">Panel de Administración</p>
            </div>

            <!-- FORM LOGIN -->
            <form action="${pageContext.request.contextPath}/administrador/login" method="post">

                <div class="mb-3">
                    <label class="form-label small fw-bold">Correo Electrónico</label>
                    <div class="input-group">
                        <span class="input-group-text bg-light">
                            <i class="bi bi-envelope"></i>
                        </span>
                        <input 
                            type="email" 
                            name="email" 
                            class="form-control" 
                            placeholder="admin@delifast.com"
                            required
                        >
                    </div>
                </div>

                <div class="mb-4">
                    <label class="form-label small fw-bold">Contraseña</label>
                    <div class="input-group">
                        <span class="input-group-text bg-light">
                            <i class="bi bi-lock"></i>
                        </span>
                        <input 
                            type="password" 
                            name="password" 
                            class="form-control" 
                            placeholder="••••••••"
                            required
                        >
                    </div>
                </div>

                <button type="submit" 
                        class="btn btn-primary w-100 py-2 fw-bold text-uppercase shadow-sm">
                    Ingresar
                </button>
            </form>

            
            <c:if test="${not empty error}">
                <div class="alert alert-danger mt-3 py-2 small text-center shadow-sm">
                    ${error}
                </div>
            </c:if>

            <!-- VOLVER -->
            <div class="text-center mt-4">
                <a href="${pageContext.request.contextPath}/inicio" 
                   class="text-decoration-none small text-muted">
                    ← Volver al sitio público
                </a>
            </div>

        </div>
    </div>
</div>

<jsp:include page="../layout/footer.jsp" />
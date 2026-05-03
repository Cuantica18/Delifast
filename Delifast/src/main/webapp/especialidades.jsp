<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ include file="layout/head.jsp" %>
<%@ include file="/layout/navbar.jsp" %>

<section class="especialidades-section py-5" id="especialidades">
    <div class="container">

        <h1 class="heading text-center mb-4">
            Nuestras <span>Especialidades</span>
        </h1>

        <div class="row g-4">

            <!-- Platos Principales -->
            <div class="col-md-4">
                <div class="esp-card card border-0 shadow-sm rounded-4 h-100 overflow-hidden">

                    <div class="esp-img-wrap position-relative">
                        <span class="badge rounded-pill text-white position-absolute top-0 end-0 m-3 px-3 py-2"
                              style="background-color: #e83e8c;">
                            Desde S/ 10.00
                        </span>

                        <img class="esp-img card-img-top"
                             src="img/pollobroster.jpg"
                             alt="Platos Principales">
                    </div>

                    <div class="esp-content card-body d-flex gap-2 align-items-start">
                        <img class="esp-icon"
                             src="img/minihamburguesa.png"
                             alt="Icono Platos">
                        <div>
                            <h3 class="mb-1 fs-5">Platos Principales</h3>
                            <p class="text-muted mb-0">
                                Una gran variedad de comida rápida para complacer tus ganas de comer
                            </p>
                        </div>
                    </div>

                </div>
            </div>

            <!-- Postres -->
            <div class="col-md-4">
                <div class="esp-card card border-0 shadow-sm rounded-4 h-100 overflow-hidden">

                    <div class="esp-img-wrap position-relative">
                        <span class="badge rounded-pill text-white position-absolute top-0 end-0 m-3 px-3 py-2"
                              style="background-color: #e83e8c;">
                            Desde S/ 3.00
                        </span>

                        <img class="esp-img card-img-top"
                             src="img/postre.jpg"
                             alt="Postres">
                    </div>

                    <div class="esp-content card-body d-flex gap-2 align-items-start">
                        <img class="esp-icon"
                             src="img/postreminid-removebg-preview.png"
                             alt="Icono Postres">
                        <div>
                            <h3 class="mb-1 fs-5">Postres</h3>
                            <p class="text-muted mb-0">
                                Una comida no está completa sin un buen postre
                            </p>
                        </div>
                    </div>

                </div>
            </div>

            <!-- Bebidas -->
            <div class="col-md-4">
                <div class="esp-card card border-0 shadow-sm rounded-4 h-100 overflow-hidden">

                    <div class="esp-img-wrap position-relative">
                        <span class="badge rounded-pill text-white position-absolute top-0 end-0 m-3 px-3 py-2"
                              style="background-color: #e83e8c;">
                            Desde S/ 2.50
                        </span>

                        <img class="esp-img card-img-top"
                             src="img/milshake.jpg"
                             alt="Bebidas">
                    </div>

                    <div class="esp-content card-body d-flex gap-2 align-items-start">
                        <img class="esp-icon"
                             src="img/minidrinks.png"
                             alt="Icono Bebidas">
                        <div>
                            <h3 class="mb-1 fs-5">Bebidas</h3>
                            <p class="text-muted mb-0">
                                Bebidas calientes y frías a preferencia del cliente
                            </p>
                        </div>
                    </div>

                </div>
            </div>

        </div>
    </div>
</section>

<!-- POPULARES -->
<section class="popular-section py-5" id="popular">
    <div class="container">

        <h1 class="heading text-center mb-4">
            Nuestros platos más <span>populares</span>
        </h1>

        <div class="row g-4">

            <!-- Item 1 -->
            <div class="col-md-4">
                <div class="pop-card card border-0 shadow-sm rounded-4 h-100 overflow-hidden">

                    <div class="pop-img-wrap position-relative">
                        <span class="badge rounded-pill text-white position-absolute top-0 end-0 m-3 px-3 py-2"
                              style="background-color: #e83e8c;">
                            S/ 10.00
                        </span>

                        <img class="pop-img card-img-top"
                             src="img/p-1.jpg"
                             alt="Hamburguesa doble">
                    </div>

                    <div class="card-body">
                        <h3 class="fs-6 mb-3">Hamburguesa doble</h3>
                        <a href="contacto.jsp"
                           class="btn text-white fw-semibold w-100 rounded-pill"
                           style="background-color: #e83e8c; border-color: #e83e8c;">
                            Ordenar ahora
                        </a>
                    </div>

                </div>
            </div>

            <!-- Item 2 -->
            <div class="col-md-4">
                <div class="pop-card card border-0 shadow-sm rounded-4 h-100 overflow-hidden">

                    <div class="pop-img-wrap position-relative">
                        <span class="badge rounded-pill text-white position-absolute top-0 end-0 m-3 px-3 py-2"
                              style="background-color: #e83e8c;">
                            S/ 10.00
                        </span>

                        <img class="pop-img card-img-top"
                             src="img/milshake2.jpg"
                             alt="Milkshake">
                    </div>

                    <div class="card-body">
                        <h3 class="fs-6 mb-3">Milkshake</h3>
                        <a href="contacto.jsp"
                           class="btn text-white fw-semibold w-100 rounded-pill"
                           style="background-color: #e83e8c; border-color: #e83e8c;">
                            Ordenar ahora
                        </a>
                    </div>

                </div>
            </div>

            <!-- Item 3 -->
            <div class="col-md-4">
                <div class="pop-card card border-0 shadow-sm rounded-4 h-100 overflow-hidden">

                    <div class="pop-img-wrap position-relative">
                        <span class="badge rounded-pill text-white position-absolute top-0 end-0 m-3 px-3 py-2"
                              style="background-color: #e83e8c;">
                            S/ 20.00
                        </span>

                        <img class="pop-img card-img-top"
                             src="img/calientitopisco.jpg"
                             alt="Calientito de Pisco">
                    </div>

                    <div class="card-body">
                        <h3 class="fs-6 mb-3">Calientito de Pisco</h3>
                        <a href="contacto.jsp"
                           class="btn text-white fw-semibold w-100 rounded-pill"
                           style="background-color: #e83e8c; border-color: #e83e8c;">
                            Ordenar ahora
                        </a>
                    </div>

                </div>
            </div>

        </div>
    </div>
</section>

<%@ include file="layout/footer.jsp" %>
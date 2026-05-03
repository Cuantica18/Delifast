<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<jsp:include page="layout/head.jsp" />
<%@ include file="/layout/navbar.jsp" %>

<section class="" id="contacto">
    <div class="container">

        <div class="text-center mb-5">
            <h1 class="fw-bold display-6" style="color: #e83e8c;">
                Contáctanos
            </h1>
            <p class="text-muted mb-0">
                Estamos listos para atenderte y brindarte el mejor sabor de DeliFast.
            </p>
        </div>

        <div class="row g-4 align-items-stretch">

            <!-- Mapa + info local -->
            <div class="col-lg-7">
                <div class="card border-0 shadow-sm rounded-4 overflow-hidden h-100">
                    
                    <div class="ratio ratio-16x9">
                        <iframe 
                            src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3885.0973765123613!2d-74.23249562394258!3d-13.15625736355178!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x91127dee1fe4b30f%3A0xfa11e480603bd669!2sAv.%20Mariscal%20C%C3%A1ceres%201478%2C%20Ayacucho%2005003!5e0!3m2!1ses-419!2spe!4v1683407896430!5m2!1ses-419!2spe"
                            style="border:0;"
                            allowfullscreen=""
                            loading="lazy"
                            title="Ubicación DeliFast">
                        </iframe>
                    </div>

                    <div class="card-body p-4">
                        <div class="row align-items-center g-4">
                            <div class="col-md-5 text-center">
                                <img src="img/home-img.png"
                                     alt="DeliFast Local"
                                     class="img-fluid rounded-4 shadow-sm">
                            </div>

                            <div class="col-md-7">
                                <h3 class="fw-bold mb-3" style="color: #e83e8c;">
                                    DeliFast
                                </h3>
                                <p class="text-muted mb-3">
                                    Comida rápida con sabor casero y calidad garantizada para que disfrutes cada pedido.
                                </p>

                                <!-- AQUÍ ESTABA EL ERROR -->
                                <ul class="list-unstyled mb-0">
                                    <li class="mb-2">
                                        <i class="bi bi-check-circle-fill me-2" style="color: #e83e8c;"></i>
                                        Ingredientes frescos
                                    </li>
                                    <li class="mb-2">
                                        <i class="bi bi-check-circle-fill me-2" style="color: #e83e8c;"></i>
                                        Entrega rápida
                                    </li>
                                    <li class="mb-2">
                                        <i class="bi bi-check-circle-fill me-2" style="color: #e83e8c;"></i>
                                        Sabor auténtico
                                    </li>
                                </ul>
                                <!-- FIN CORRECCIÓN -->
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Formulario -->
            <div class="col-lg-5">
                <div class="card border-0 shadow-sm rounded-4 h-100">
                    <div class="card-body p-4 p-md-5">

                        <h3 class="fw-bold mb-4 text-center" style="color: #e83e8c;">
                            Envíanos un mensaje
                        </h3>

                        <form action="ContactoServlet" method="post">

                            <div class="mb-3">
                                <label class="form-label fw-semibold" style="color: #e83e8c;">
                                    Nombre completo
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text">
                                        <i class="bi bi-person-fill" style="color: #e83e8c;"></i>
                                    </span>
                                    <input type="text"
                                           name="nombre"
                                           class="form-control"
                                           placeholder="Ingresa tu nombre"
                                           required>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-semibold" style="color: #e83e8c;">
                                    Correo electrónico
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text">
                                        <i class="bi bi-envelope-fill" style="color: #e83e8c;"></i>
                                    </span>
                                    <input type="email"
                                           name="email"
                                           class="form-control"
                                           placeholder="Ingresa tu correo"
                                           required>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-semibold" style="color: #e83e8c;">
                                    Teléfono
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text">
                                        <i class="bi bi-telephone-fill" style="color: #e83e8c;"></i>
                                    </span>
                                    <input type="tel"
                                           name="telefono"
                                           class="form-control"
                                           placeholder="Ingresa tu teléfono"
                                           required>
                                </div>
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-semibold" style="color: #e83e8c;">
                                    Mensaje
                                </label>
                                <textarea name="mensaje"
                                          class="form-control"
                                          rows="5"
                                          placeholder="Escribe tu mensaje aquí..."
                                          required></textarea>
                            </div>

                            <div class="d-grid">
                                <button type="submit"
                                        class="btn btn-lg text-white fw-semibold"
                                        style="background-color: #e83e8c; border-color: #e83e8c;">
                                    <i class="bi bi-send-fill me-2"></i>
                                    Enviar Mensaje
                                </button>
                            </div>

                        </form>
                    </div>
                </div>
            </div>

        </div>

        <!-- Tarjetas de info -->
        <div class="row g-4 mt-4">
            <div class="col-md-6 col-lg-3">
                <div class="card border-0 shadow-sm rounded-4 text-center h-100">
                    <div class="card-body p-4">
                        <i class="bi bi-geo-alt-fill fs-1 mb-3" style="color: #e83e8c;"></i>
                        <h5 class="fw-bold" style="color: #e83e8c;">Dirección</h5>
                        <p class="text-muted mb-0">Av. Mariscal Cáceres 1478, Ayacucho</p>
                    </div>
                </div>
            </div>

            <div class="col-md-6 col-lg-3">
                <div class="card border-0 shadow-sm rounded-4 text-center h-100">
                    <div class="card-body p-4">
                        <i class="bi bi-telephone-fill fs-1 mb-3" style="color: #e83e8c;"></i>
                        <h5 class="fw-bold" style="color: #e83e8c;">Teléfono</h5>
                        <p class="text-muted mb-0">+51  981 731 695</p>
                    </div>
                </div>
            </div>

            <div class="col-md-6 col-lg-3">
                <div class="card border-0 shadow-sm rounded-4 text-center h-100">
                    <div class="card-body p-4">
                        <i class="bi bi-envelope-fill fs-1 mb-3" style="color: #e83e8c;"></i>
                        <h5 class="fw-bold" style="color: #e83e8c;">Email</h5>
                        <p class="text-muted mb-0">info@delifast.com</p>
                    </div>
                </div>
            </div>

            <div class="col-md-6 col-lg-3">
                <div class="card border-0 shadow-sm rounded-4 text-center h-100">
                    <div class="card-body p-4">
                        <i class="bi bi-clock-fill fs-1 mb-3" style="color: #e83e8c;"></i>
                        <h5 class="fw-bold" style="color: #e83e8c;">Horario</h5>
                        <p class="text-muted mb-0">Lun - Dom: 10:00 AM - 11:00 PM</p>
                    </div>
                </div>
            </div>
        </div>

    </div>
</section>

<jsp:include page="layout/footer.jsp" />
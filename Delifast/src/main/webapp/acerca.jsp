<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ include file="layout/head.jsp" %>
<%@ include file="/layout/navbar.jsp" %>

<section class="acercadenosotros-section" id="acercadenosotros">
    <div class="container">

        <h2 class="heading text-center mb-4">
            <span>Acerca de Nosotros</span>
        </h2>

        <div class="contenido-nosotros mx-auto mb-4" style="max-width: 900px;">
            <p>
                En DeliFast, creemos que la comida rápida no tiene por qué ser aburrida. Nacimos con una sola misión:
                ofrecer sabor, calidad y rapidez en cada bocado. Desde nuestras jugosas hamburguesas y papas crocantes,
                hasta nuestros wraps, alitas y bebidas heladas, cada producto es preparado con ingredientes frescos y
                mucho corazón. ¡Nos apasiona la cocina urbana!
            </p>

            <p>
                El buen servicio y ver a nuestros clientes disfrutar. Ya sea que vengas con amigos, en familia o solo
                por un antojo, estamos aquí para servirte con una sonrisa y entregarte una experiencia deliciosa,
                rápida y accesible. ¡Porque la comida rápida también puede ser increíble!
            </p>

            <div class="text-center my-4">
                <video class="video-nosotros" autoplay loop muted playsinline>
                    <source src="videos/SS.mp4" type="video/mp4">
                    Tu navegador no soporta el elemento de video.
                </video>
            </div>
        </div>

        <!-- Tarjetas de servicios -->
        <div class="servicios-cards row g-3 justify-content-center">

            <div class="col-md-4">
                <div class="servicio-card h-100">
                    <div class="icon-circle">
                        <i class="bi bi-truck-front"></i>
                    </div>
                    <h3>Entrega Rápida</h3>
                    <p>Recibe tu pedido en tiempo récord sin perder la calidad</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="servicio-card h-100">
                    <div class="icon-circle">
                        <i class="bi bi-check-lg"></i>
                    </div>
                    <h3>La Mejor Comida</h3>
                    <p>Ingredientes frescos y sabores auténticos en cada platillo</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="servicio-card h-100">
                    <div class="icon-circle">
                        <i class="bi bi-clock-fill"></i>
                    </div>
                    <h3>Horario Extendido</h3>
                    <p>Abierto todos los días de 10:00 AM a 11:00 PM</p>
                </div>
            </div>

        </div>
    </div>
</section>

<%@ include file="layout/footer.jsp" %>

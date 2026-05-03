<%@ page contentType="text/html; charset=UTF-8" %>

<%@ include file="layout/head.jsp" %>
<%@ include file="/layout/navbar.jsp" %>

<section class="home-hero" id="home">
    <div class="container">
        <div class="row align-items-center g-4">

            <!-- TEXTO -->
            <div class="col-lg-6">
                <div class="home-hero__content">
                    <h1 class="display-5 fw-bold mb-3 brand-title">
                        BIENVENIDO A DELIFAST
                    </h1>

                    <p class="mb-3">
                        DeliFast se presenta como un restaurante de comida rápida que estará enfocado en ofrecer una
                        experiencia única y conveniente para sus clientes.
                    </p>

                    <p class="mb-3">
                        Donde podrás explorar nuestro menú variado, realizar pedidos con facilidad y disfrutar
                        de una experiencia sin complicaciones.
                    </p>

                    <p class="emoji-text mb-4">
                        ¡Sabor, calidad y rapidez en cada bocado!
                    </p>

                    <!-- BOTÓN MENÚ -->
                     
  					<a href="${pageContext.request.contextPath}/menu.jsp" class="btn btn-accent px-4 py-2">
					    VER MENÚ
					</a>
					  				  					  	  
					

                    
                </div>
            </div>

            <!-- IMAGEN -->
            <div class="col-lg-6 text-center">
            <img src="img/home-img.png" alt="Comida rápida DeliFast" class="img-fluid home-hero__image" />

            </div>

        </div>
    </div>
</section>

<%@ include file="layout/footer.jsp" %>
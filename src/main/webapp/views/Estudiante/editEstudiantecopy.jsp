<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
	<title>Canguritos Kindergarten</title>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
	<link rel="stylesheet" href="assets/css/main.css">
	<link rel="stylesheet" href="assets/css/estilos.css">

	  <!-- Favicons -->
	  <link href="assets/img/canguro.png" rel="icon">
</head>
<body>
	<!-- SideBar -->
	<section class="full-box cover dashboard-sideBar">
		<div class="full-box dashboard-sideBar-bg btn-menu-dashboard"></div>
		<div class="full-box dashboard-sideBar-ct">
			<!--SideBar Title -->
			<div class="full-box text-uppercase text-center text-titles dashboard-sideBar-title">
				Canguritos Kindergarten <i class="zmdi zmdi-close btn-menu-dashboard visible-xs"></i>
			</div>
			<!-- SideBar User info -->
			<div class="full-box dashboard-sideBar-UserInfo">
				<figure class="full-box">
					<img src="assets/img/LogoUser.png" alt="UserIcon">
					<figcaption class="text-center text-titles">
					${listar[0].nombreEstudiante} ${listar[0].apellidoEstudiante}
					</figcaption>
				</figure>
				<ul class="full-box list-unstyled text-center">
					<li>
					</li>
					<li>
						<a href="index.jsp" class="btn-exit-system">
							<i class="zmdi zmdi-power"></i>
						</a>
					</li>
				</ul>
			</div>
			<!-- SideBar Menu -->
			<ul class="list-unstyled full-box dashboard-sideBar-Menu">
				<li>
					<a href="estudiante?accion=dashboardAcudiente">
						<i class="zmdi zmdi-home zmdi-hc-fw"></i> Inicio
					</a>
				</li>
	
				<li>
					<a href="#!" class="btn-sideBar-SubMenu">
						<i class="zmdi zmdi-case zmdi-hc-fw"></i>
						Funcionalidades
					</a>
					<ul class="list-unstyled full-box">
						<li>
							<a href="matricula?accion=consultarMatriculaEst">
								<i class="zmdi zmdi-assignment zmdi-hc-fw"></i>
								 Crear Matrícula</a>
						</li>
						<li>
							<a href="estudiante?accion=consultarEst">
								<i class="zmdi zmdi-account-box zmdi-hc-fw"></i>
								Mi perfil </a>
						</li>
					</ul>
				</li>
			</ul>
		</div>
	</section>

	<!-- Content page-->
	<section class="full-box dashboard-contentPage">
		<!-- NavBar -->
		<nav class="full-box dashboard-Navbar">
			<ul class="full-box list-unstyled text-right">
				<li class="pull-left">
					<a href="#!" class="btn-menu-dashboard"><i class="zmdi zmdi-more-vert"></i></a>
				</li>
				<li>
					<a href="./assets/docs/Constancia.pdf" download style="text-decoration:none"> Constancia </a>
				</a>
			</li>
		</ul>
	</nav>
		<!-- Content page -->
		<div class="container-fluid">
			<div class="page-header">
			  <h1 class="text-titles"><i class="zmdi zmdi-account zmdi-hc-fw"></i> Estudiantes <small>Administrador</small></h1>
			</div>
		</div>
		<div class="container-fluid">
			<div class="row">
				<div class="col-xs-12">
					<ul class="nav nav-tabs" style="margin-bottom: 15px;">

			  <li><a href="estudiante?accion=editarEst" style="text-decoration:none">Editar</a></li>
              <li><a href="estudiante?accion=consultarEst" style="text-decoration:none">Consultar</a></li>

					</ul>
					<div id="myTabContent" class="tab-content">
						<div class="tab-pane fade active in">
							<div class="container-fluid">
								<div class="row">
									<div class="formulario__grupo-input">
									    <form action="estudiante" method="POST" class="formulario" id="formulario">
                                            <c:forEach var="estudiante" items="${estudianteLists}">
											<input type="hidden" name="idEstudiante" value="${estudiante.idEstudiante}">

									    	<div class="formulario__grupo" id="grupo__nombreEstudiante">
											  <label for="nombreEstudiante" class="formulario__label">Nombre</label>
											  <div class="formulario__grupo-input">
											  <input class="formulario__input" type="text" name="nombreEstudiante" id="nombreEstudiante"  value="${estudiante.getNombreEstudiante()}">
											  <i class="formulario__validacion-estado fas fa-times-circle"></i>
											</div>
												<p class="formulario__input-error">Debe ser de 4 a 16 dígitos y solo puede contener letras</p>
											</div>

											<div class="formulario__grupo" id="grupo__apellidoEstudiante">
											  <label for="apellidoEstudiante" class="formulario__label">Apellido</label>
											  <div class="formulario__grupo-input">
											  <input class="formulario__input" type="text" name="apellidoEstudiante" id="apellidoEstudiante" value="${estudiante.getApellidoEstudiante()}">
											  <i class="formulario__validacion-estado fas fa-times-circle"></i>
											</div>
												<p class="formulario__input-error">Debe ser de 4 a 16 dígitos y solo puede contener letras</p>
											</div>

											<div class="formulario__grupo">
											  <label class="formulario__label">Tipo documento</label>
											  <div class="formulario__grupo-input">
											<select class="formulario__input" name="tipoDocumento" id="tipoDocumento">
												<option value="RC" ${estudiante.tipoDocumento == 'RC' ? 'selected' : ''}>RC</option>
												<option value="TI" ${estudiante.tipoDocumento == 'TI' ? 'selected' : ''}>TI</option>
												<option value="NIUP" ${estudiante.tipoDocumento == 'NIUP' ? 'selected' : ''}>NIUP</option>
											</select>
											  </div>
											</div>

											<div class="formulario__grupo" id="grupo__documentoEstudiante">
											  <label for="documentoEstudiante" class="formulario__label">Número de documento</label>
											  <div class="formulario__grupo-input">
											  <input class="formulario__input" type="text" name="documentoEstudiante" id="documentoEstudiante" value="${estudiante.getDocumentoEstudiante()}">
											  <i class="formulario__validacion-estado fas fa-times-circle"></i>
											</div>
												<p class="formulario__input-error">Solo puede contener números, máximo 10 dígitos</p>
											</div>

											<div class="formulario__grupo">
											  <label class="formulario__label">Fecha Nacimiento</label>
											  <div class="formulario__grupo-input">
											  <input class="formulario__input" type="date" name="fechaNacimiento" id="fechaNacimiento" value="${estudiante.getFechaNacimiento()}">
											  <i class="formulario__validacion-estado fas fa-times-circle"></i>
											  </div>
											</div>

											<div class="formulario__grupo">
												<label class="formulario__label">Rh</label>
												<div class="formulario__grupo-input">
											<select class="formulario__input" name="rhEstudiante" id="rhEstudiante">
												<option value="A+" ${estudiante.rhEstudiante == 'A+' ? 'selected' : ''}>A+</option>
												<option value="A-" ${estudiante.rhEstudiante == 'A-' ? 'selected' : ''}>A-</option>
												<option value="B+" ${estudiante.rhEstudiante == 'B+' ? 'selected' : ''}>B+</option>
												<option value="B-" ${estudiante.rhEstudiante == 'B-' ? 'selected' : ''}>B-</option>
												<option value="AB+" ${estudiante.rhEstudiante == 'AB+' ? 'selected' : ''}>AB+</option>
												<option value="AB-" ${estudiante.rhEstudiante == 'AB-' ? 'selected' : ''}>AB-</option>
												<option value="O+" ${estudiante.rhEstudiante == 'O+' ? 'selected' : ''}>O+</option>
												<option value="O-" ${estudiante.rhEstudiante == 'O-' ? 'selected' : ''}>O-</option>
											</select>
											</div>
										</div>

											<div class="formulario__grupo" id="grupo__ciudadNacimiento">
												<label for="ciudadNacimiento" class="formulario__label">Ciudad</label>
												<div class="formulario__grupo-input">
												<input class="formulario__input" type="text" name="ciudadNacimiento" id="ciudadNacimiento" value="${estudiante.getCiudadNacimiento()}">
												<i class="formulario__validacion-estado fas fa-times-circle"></i>
											    </div>
												<p class="formulario__input-error">Debe ser de 5 a 10 dígitos y solo puede contener letras</p>
											</div>

											<div class="formulario__grupo">
												<label class="formulario__label">Dirección</label>
												<div class="formulario__grupo-input">
												<input class="formulario__input" type="text" name="direccionEstudiante" id="direccionEstudiante" value="${estudiante.getDireccionEstudiante()}">
												<i class="formulario__validacion-estado fas fa-times-circle"></i>
												</div>
											</div>

											<div class="formulario__grupo">
												<label class="formulario__label">Género</label>
												<div class="formulario__grupo-input">
											<select class="formulario__input" name="sexoEstudiante" id="sexoEstudiante">
												<option value="Femenino" ${estudiante.sexoEstudiante == 'Femenino' ? 'selected' : ''}>Femenino</option>
												<option value="Masculino" ${estudiante.sexoEstudiante == 'Masculino' ? 'selected' : ''}>Masculino</option>
											</select>
										    	</div>
											</div>
											<br>
										    <div class="formulario__grupo formulario__grupo-btn-enviar">
										    	<button class="btn btn-info btn-raised btn-sm" name="accion" value="actualizarEst" style="height: 40px;" onclick="return ConfirmEdicion()" onclick="return valtel()"><i class="zmdi zmdi-floppy"></i> EDITAR</button>
										    </div> 
                                        </c:forEach>
									    </form>
									</div>
								</div>
							</div>
						</div>
					</div>
						</div>
							</div>
								</div>
									</section>

    <!--====== Scripts -->
    <script src="assets/js/jquery-3.1.1.min.js"></script>
    <script src="assets/js/sweetalert2.min.js"></script>
    <script src="assets/js/bootstrap.min.js"></script>
    <script src="assets/js/material.min.js"></script>
    <script src="assets/js/ripples.min.js"></script>
    <script src="assets/js/jquery.mCustomScrollbar.concat.min.js"></script>
    <script src="assets/js/main.js"></script>
    <script src="assets/js/validaciones/validarEstudiante.js"></script>
    <script src="https://kit.fontawesome.com/2c36e9b7b1.js" crossorigin="anonymous"></script>
    <script>
      $.material.init();
    </script>
  </body>
  </html>

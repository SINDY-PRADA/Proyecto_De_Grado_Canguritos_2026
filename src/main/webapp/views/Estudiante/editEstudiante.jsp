
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="es">

<head>
    <title>Canguritos Kindergarten</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">

    <link rel="stylesheet" href="assets/css/main.css">
    <link rel="stylesheet" href="assets/css/estilos.css">
    <link href="assets/img/canguro.png" rel="icon">
</head>

<body>

    <!-- Sidebar -->
    <section class="full-box dashboard-sideBar">

        <div class="full-box dashboard-sideBar-bg"></div>

        <div class="full-box dashboard-sideBar-ct">

            <div class="full-box text-uppercase text-center text-titles dashboard-sideBar-title">
                Canguritos Kindergarten
                <i class="zmdi zmdi-close btn-menu-dashboard visible-xs"></i>
            </div>

            <div class="full-box dashboard-sideBar-UserInfo">

                <figure class="full-box">
                    <img src="assets/img/avatar.jpg" alt="Usuario">
                    <figcaption class="text-center text-titles">
                        Administrador
                    </figcaption>
                </figure>

                <ul class="full-box list-unstyled text-center">
                    <li></li>
                    <li>
                        <a href="index.jsp" class="btn-exit-system">
                            <i class="zmdi zmdi-power"></i>
                        </a>
                    </li>
                </ul>

            </div>

            <ul class="list-unstyled full-box dashboard-sideBar-Menu">

                <li>
                    <a href="matricula?accion=dashboardAdmin">
                        <i class="zmdi zmdi-view-dashboard zmdi-hc-fw"></i>
                        Dashboard
                    </a>
                </li>

                <li>

                    <a href="#!" class="btn-sideBar-SubMenu">
                        <i class="zmdi zmdi-case zmdi-hc-fw"></i>
                        Funcionalidades
                    </a>

                    <ul class="list-unstyled full-box">

                        <li>
                            <a href="matricula?accion=consultarMatricula">
                                <i class="zmdi zmdi-assignment zmdi-hc-fw"></i>
                                Matrículas
                            </a>
                        </li>

                        <li>
                            <a href="estudiante?accion=consultarEstudiante">
                                <i class="zmdi zmdi-accounts zmdi-hc-fw"></i>
                                Estudiantes
                            </a>
                        </li>

                        <li>
                            <a href="acudiente?accion=consultarAcudiente">
                                <i class="zmdi zmdi-account zmdi-hc-fw"></i>
                                Acudientes
                            </a>
                        </li>

                        <li>
                            <a href="usuario?accion=consultarUsuario">
                                <i class="zmdi zmdi-account-box zmdi-hc-fw"></i>
                                Usuarios
                            </a>
                        </li>

                        <li>
                            <a href="preguntasFrecuentes?accion=consultar">
                                <i class="zmdi zmdi-comment-list zmdi-hc-fw"></i>
                                Preguntas frecuentes
                            </a>
                        </li>

                    </ul>
                </li>

            </ul>
        </div>
    </section>

    <!-- Contenido -->
    <section class="full-box dashboard-contentPage">

        <!-- Navbar -->
        <nav class="full-box dashboard-Navbar">

            <ul class="full-box list-unstyled text-right">
                <li class="pull-left">
                    <a href="#!" class="btn-menu-dashboard">
                        <i class="zmdi zmdi-more-vert"></i>
                    </a>
                </li>
            </ul>

        </nav>

        <!-- Encabezado -->
        <div class="container-fluid">

            <div class="page-header">
                <h1 class="text-titles">
                    <i class="zmdi zmdi-account zmdi-hc-fw"></i>
                    Estudiantes
                    <small>Administrador</small>
                </h1>
            </div>

        </div>

        <div class="container-fluid">

            <div class="row">

                <div class="col-xs-12">

                    <!-- Pestañas -->
                    <ul class="nav nav-tabs" style="margin-bottom: 15px;">

                        <li>
                            <a href="estudiante?accion=añadirEstudiante" style="text-decoration:none">
                                Agregar
                            </a>
                        </li>

                        <li class="active">
                            <a href="estudiante?accion=editarEstudiante" style="text-decoration:none">
                                Editar
                            </a>
                        </li>

                        <li>
                            <a href="estudiante?accion=consultarEstudiante" style="text-decoration:none">
                                Consultar
                            </a>
                        </li>

                    </ul>

                    <div id="myTabContent" class="tab-content">

                        <div class="tab-pane fade active in">

                            <div class="container-fluid">

                                <div class="row">

                                    <div class="formulario__grupo-input">

                                        <c:forEach var="estudiante" items="${estudianteLists}">

                                            <!-- FORMULARIO DE EDICIÓN -->
                                            <form action="estudiante?accion=actualizar"
                                                  method="POST"
                                                  class="formulario"
                                                  id="formulario">

                                                <!-- IDENTIFICADOR DEL ESTUDIANTE -->
                                                <input type="hidden"
                                                       name="idEstudiante"
                                                       value="${estudiante.getIdEstudiante()}">

                                                <!-- NOMBRE -->
                                                <div class="formulario__grupo" id="grupo__nombreEstudiante">

                                                    <label for="nombreEstudiante" class="formulario__label">
                                                        Nombre
                                                    </label>

                                                    <div class="formulario__grupo-input">

                                                        <input class="formulario__input"
                                                               type="text"
                                                               name="nombreEstudiante"
                                                               id="nombreEstudiante"
                                                               value="${estudiante.getNombreEstudiante()}">

                                                        <i class="formulario__validacion-estado fas fa-times-circle"></i>

                                                    </div>

                                                    <p class="formulario__input-error">
                                                        Debe ser de 4 a 16 caracteres y solo puede contener letras.
                                                    </p>

                                                </div>

                                                <!-- APELLIDO -->
                                                <div class="formulario__grupo" id="grupo__apellidoEstudiante">

                                                    <label for="apellidoEstudiante" class="formulario__label">
                                                        Apellido
                                                    </label>

                                                    <div class="formulario__grupo-input">

                                                        <input class="formulario__input"
                                                               type="text"
                                                               name="apellidoEstudiante"
                                                               id="apellidoEstudiante"
                                                               value="${estudiante.getApellidoEstudiante()}">

                                                        <i class="formulario__validacion-estado fas fa-times-circle"></i>

                                                    </div>

                                                    <p class="formulario__input-error">
                                                        Debe ser de 4 a 16 caracteres y solo puede contener letras.
                                                    </p>

                                                </div>

                                                <!-- TIPO DOCUMENTO -->
                                                <div class="formulario__grupo">

                                                    <label for="tipoDocumento" class="formulario__label">
                                                        Tipo documento
                                                    </label>

                                                    <div class="formulario__grupo-input">

                                                        <select class="formulario__input"
                                                                name="tipoDocumento"
                                                                id="tipoDocumento">

                                                            <option value="RC"
                                                                ${estudiante.getTipoDocumento() == 'RC' ? 'selected' : ''}>
                                                                RC
                                                            </option>

                                                            <option value="TI"
                                                                ${estudiante.getTipoDocumento() == 'TI' ? 'selected' : ''}>
                                                                TI
                                                            </option>

                                                            <option value="NIUP"
                                                                ${estudiante.getTipoDocumento() == 'NIUP' ? 'selected' : ''}>
                                                                NIUP
                                                            </option>

                                                        </select>

                                                    </div>

                                                </div>

                                                <!-- DOCUMENTO -->
                                                <div class="formulario__grupo" id="grupo__documentoEstudiante">

                                                    <label for="documentoEstudiante" class="formulario__label">
                                                        Número de documento
                                                    </label>

                                                    <div class="formulario__grupo-input">

                                                        <input class="formulario__input"
                                                               type="text"
                                                               name="documentoEstudiante"
                                                               id="documentoEstudiante"
                                                               value="${estudiante.getDocumentoEstudiante()}">

                                                        <i class="formulario__validacion-estado fas fa-times-circle"></i>

                                                    </div>

                                                    <p class="formulario__input-error">
                                                        Solo puede contener números, máximo 10 dígitos.
                                                    </p>

                                                </div>

                                                <!-- FECHA NACIMIENTO -->
                                                <div class="formulario__grupo">

                                                    <label for="fechaNacimiento" class="formulario__label">
                                                        Fecha Nacimiento
                                                    </label>

                                                    <div class="formulario__grupo-input">

                                                        <input class="formulario__input"
                                                               type="date"
                                                               name="fechaNacimiento"
                                                               id="fechaNacimiento"
                                                               value="${estudiante.getFechaNacimiento()}">

                                                        <i class="formulario__validacion-estado fas fa-times-circle"></i>

                                                    </div>

                                                </div>

                                                <!-- RH -->
                                                <div class="formulario__grupo">

                                                    <label for="rhEstudiante" class="formulario__label">
                                                        Rh
                                                    </label>

                                                    <div class="formulario__grupo-input">

                                                        <select class="formulario__input"
                                                                name="rhEstudiante"
                                                                id="rhEstudiante">

                                                            <option value="A+" ${estudiante.getRhEstudiante() == 'A+' ? 'selected' : ''}>A+</option>
                                                            <option value="O+" ${estudiante.getRhEstudiante() == 'O+' ? 'selected' : ''}>O+</option>
                                                            <option value="B+" ${estudiante.getRhEstudiante() == 'B+' ? 'selected' : ''}>B+</option>
                                                            <option value="AB+" ${estudiante.getRhEstudiante() == 'AB+' ? 'selected' : ''}>AB+</option>
                                                            <option value="A-" ${estudiante.getRhEstudiante() == 'A-' ? 'selected' : ''}>A-</option>
                                                            <option value="O-" ${estudiante.getRhEstudiante() == 'O-' ? 'selected' : ''}>O-</option>
                                                            <option value="B-" ${estudiante.getRhEstudiante() == 'B-' ? 'selected' : ''}>B-</option>
                                                            <option value="AB-" ${estudiante.getRhEstudiante() == 'AB-' ? 'selected' : ''}>AB-</option>

                                                        </select>

                                                    </div>

                                                </div>

                                                <!-- CIUDAD -->
                                                <div class="formulario__grupo" id="grupo__ciudadNacimiento">

                                                    <label for="ciudadNacimiento" class="formulario__label">
                                                        Ciudad
                                                    </label>

                                                    <div class="formulario__grupo-input">

                                                        <input class="formulario__input"
                                                               type="text"
                                                               name="ciudadNacimiento"
                                                               id="ciudadNacimiento"
                                                               value="${estudiante.getCiudadNacimiento()}">

                                                        <i class="formulario__validacion-estado fas fa-times-circle"></i>

                                                    </div>

                                                    <p class="formulario__input-error">
                                                        Debe ser de 5 a 10 caracteres y solo puede contener letras.
                                                    </p>

                                                </div>

                                                <!-- DIRECCIÓN -->
                                                <div class="formulario__grupo">

                                                    <label for="direccionEstudiante" class="formulario__label">
                                                        Dirección
                                                    </label>

                                                    <div class="formulario__grupo-input">

                                                        <input class="formulario__input"
                                                               type="text"
                                                               name="direccionEstudiante"
                                                               id="direccionEstudiante"
                                                               value="${estudiante.getDireccionEstudiante()}">

                                                        <i class="formulario__validacion-estado fas fa-times-circle"></i>

                                                    </div>

                                                </div>

                                                <!-- GÉNERO -->
                                                <div class="formulario__grupo">

                                                    <label for="sexoEstudiante" class="formulario__label">
                                                        Género
                                                    </label>

                                                    <div class="formulario__grupo-input">

                                                        <select class="formulario__input"
                                                                name="sexoEstudiante"
                                                                id="sexoEstudiante">

                                                            <option value="Femenino"
                                                                ${estudiante.getSexoEstudiante() == 'Femenino' ? 'selected' : ''}>
                                                                Femenino
                                                            </option>

                                                            <option value="Masculino"
                                                                ${estudiante.getSexoEstudiante() == 'Masculino' ? 'selected' : ''}>
                                                                Masculino
                                                            </option>

                                                        </select>

                                                    </div>

                                                </div>

                                                <!-- ESTADO -->
                                                <div class="formulario__grupo">

                                                    <label for="estadoEstudiante" class="formulario__label">
                                                        Estado
                                                    </label>

                                                    <div class="formulario__grupo-input">

                                                        <select name="estadoEstudiante"
                                                                id="estadoEstudiante"
                                                                class="formulario__input">

                                                            <option value="true"
                                                                ${estudiante.getEstadoEstudiante() ? 'selected' : ''}>
                                                                Activo
                                                            </option>

                                                            <option value="false"
                                                                ${!estudiante.getEstadoEstudiante() ? 'selected' : ''}>
                                                                Inactivo
                                                            </option>

                                                        </select>

                                                    </div>

                                                </div>

                                                <br>

                                                <!-- BOTÓN GUARDAR -->
                                                <div class="formulario__grupo formulario__grupo-btn-enviar">

                                                    <button type="submit"
                                                            class="btn btn-info btn-raised btn-sm"
                                                            style="height: 40px;">

                                                        <i class="zmdi zmdi-floppy"></i>
                                                        GUARDAR CAMBIOS

                                                    </button>

                                                </div>

                                            </form>

                                        </c:forEach>

                                    </div>

                                </div>

                            </div>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </section>

    <!-- Scripts -->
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

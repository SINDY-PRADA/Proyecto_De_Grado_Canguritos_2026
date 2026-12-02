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

    <!-- SideBar -->
    <section class="full-box cover dashboard-sideBar">

        <div class="full-box dashboard-sideBar-bg btn-menu-dashboard"></div>

        <div class="full-box dashboard-sideBar-ct">

            <!-- SideBar Title -->
            <div class="full-box text-uppercase text-center text-titles dashboard-sideBar-title">
                Canguritos Kindergarten
                <i class="zmdi zmdi-close btn-menu-dashboard visible-xs"></i>
            </div>

            <!-- SideBar User info -->
            <div class="full-box dashboard-sideBar-UserInfo">

                <figure class="full-box">
                    <img src="assets/img/LogoUser.png" alt="UserIcon">

                    <figcaption class="text-center text-titles">
                        ${listar[0].nombreEstu} ${listar[0].apellidoEstu}
                    </figcaption>
                </figure>

                <ul class="full-box list-unstyled text-center">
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
                        <i class="zmdi zmdi-home zmdi-hc-fw"></i>
                        Inicio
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
                                Crear Matrícula
                            </a>
                        </li>

                        <li>
                            <a href="estudiante?accion=consultarEst">
                                <i class="zmdi zmdi-account-box zmdi-hc-fw"></i>
                                Mi perfil
                            </a>
                        </li>

                    </ul>
                </li>

            </ul>

        </div>
    </section>

    <!-- Content page -->
    <section class="full-box dashboard-contentPage">

        <!-- NavBar -->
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
                    Matrícula
                    <small>Estudiante</small>
                </h1>
            </div>

        </div>

        <div class="container-fluid">

            <div class="row">

                <div class="col-xs-12">

                    <ul class="nav nav-tabs" style="margin-bottom: 15px;">

                        <li>
                            <a href="matricula?accion=añadirMatricula" style="text-decoration:none">
                                Agregar
                            </a>
                        </li>

                        <li>
                            <a href="matricula?accion=editarMatriculaEts" style="text-decoration:none">
                                Editar
                            </a>
                        </li>

                        <li>
                            <a href="matricula?accion=consultarMatriculaEst" style="text-decoration:none">
                                Consultar
                            </a>
                        </li>

                    </ul>

                    <div id="myTabContent" class="tab-content">

                        <div class="tab-pane fade active in">

                            <div class="container-fluid">

                                <div class="row">

                                    <div class="formulario__grupo-input">

                                        <!-- FORMULARIO -->
                                        <form action="matricula"
                                              method="POST"
                                              enctype="multipart/form-data"
                                              class="formulario"
                                              id="formulario">

                                            <!-- Mensaje de error -->
                                            <c:if test="${not empty error}">
                                                <div class="alert alert-danger">
                                                    ${error}
                                                </div>
                                            </c:if>

                                            <!-- Seleccionar estudiante -->
                                            <div class="formulario__grupo" id="grupo__estu">

                                                <label for="estu" class="formulario__label">
                                                    Seleccionar estudiante
                                                </label>

                                                <div class="formulario__grupo-input">

                                                    <select class="formulario__input"
                                                            name="estu"
                                                            id="estu"
                                                            required
                                                            onchange="mostrarEstudiante()">

                                                        <option value="">
                                                            Seleccione un estudiante
                                                        </option>

                                                        <c:forEach var="estudiante" items="${estudiantes}">

                                                            <option value="${estudiante.idEstudiante}"
                                                                    data-nombre="${estudiante.nombreEstudiante}"
                                                                    data-apellido="${estudiante.apellidoEstudiante}">
                                                                ${estudiante.nombreEstudiante}
                                                                ${estudiante.apellidoEstudiante}
                                                            </option>

                                                        </c:forEach>

                                                    </select>

                                                </div>

                                            </div>

                                            <!-- Nombre automático del estudiante -->
                                            <div class="formulario__grupo" id="grupo__nombreEstudiante">

                                                <label for="nombreEstu" class="formulario__label">
                                                    Nombre del estudiante
                                                </label>

                                                <div class="formulario__grupo-input">

                                                    <input type="text"
                                                           class="formulario__input"
                                                           id="nombreEstu"
                                                           readonly>

                                                </div>

                                            </div>

                                            <!-- Apellido automático del estudiante -->
                                            <div class="formulario__grupo" id="grupo__apellidoEstudiante">

                                                <label for="apellidoEstu" class="formulario__label">
                                                    Apellido del estudiante
                                                </label>

                                                <div class="formulario__grupo-input">

                                                    <input type="text"
                                                           class="formulario__input"
                                                           id="apellidoEstu"
                                                           readonly>

                                                </div>

                                            </div>

                                            <!-- Archivo PDF -->
                                            <div class="formulario__grupo">

                                                <label class="formulario__label" for="file-upload">
                                                    Archivo PDF
                                                </label>

                                                <label for="file-upload" class="subir">
                                                    <i class="fas fa-cloud-upload-alt"></i>
                                                    Subir archivo
                                                </label>

                                                <input
                                                    id="file-upload"
                                                    type="file"
                                                    name="Archivo"
                                                    accept=".pdf,application/pdf"
                                                    onchange="cambiar()"
                                                    required
                                                    style="display:none;"
                                                />

                                                <div id="info"></div>

                                            </div>

                                            <!-- Observación del acudiente -->
                                            <div class="formulario__grupo">

                                                <label for="observacionEstudiante" class="formulario__label">
                                                    Observación del acudiente
                                                </label>

                                                <div class="formulario__grupo-input">

                                                    <textarea
                                                        class="formulario__input"
                                                        name="observacionEstudiante"
                                                        id="observacionEstudiante"
                                                        rows="3"></textarea>

                                                </div>

                                            </div>

                                            <!-- Año de matrícula -->
                                            <div class="formulario__grupo">

                                                <label for="anoMatricula" class="formulario__label">
                                                    Año de matrícula
                                                </label>

                                                <div class="formulario__grupo-input">

                                                    <input
                                                        type="number"
                                                        class="formulario__input"
                                                        name="anoMatricula"
                                                        id="anoMatricula"
                                                        min="2026"
                                                        max="2100"
                                                        required>

                                                </div>

                                            </div>

                                            <!-- Grado -->
                                            <div class="formulario__grupo">

                                                <label for="gradoMatricula" class="formulario__label">
                                                    Grado al que desea ingresar
                                                </label>

                                                <div class="formulario__grupo-input">

                                                    <select
                                                        class="formulario__input"
                                                        name="gradoMatricula"
                                                        id="gradoMatricula"
                                                        required>

                                                        <option value="">Seleccione un grado</option>
                                                        <option value="Jardin">Jardin</option>
                                                        <option value="Prejardin">Prejardin</option>

                                                    </select>

                                                </div>

                                            </div>

                                            <br>

                                            <!-- Botón agregar -->
                                            <div class="formulario__grupo formulario__grupo-btn-enviar">

                                                <button type="submit"
                                                        class="btn btn-info btn-raised btn-sm"
                                                        name="accion"
                                                        value="add"
                                                        style="height: 40px;"
                                                        onclick="return ConfirmRegistro();">

                                                    <i class="zmdi zmdi-floppy"></i>
                                                    AGREGAR

                                                </button>

                                            </div>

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

    <!-- Scripts -->
    <script src="assets/js/jquery-3.1.1.min.js"></script>
    <script src="assets/js/sweetalert2.min.js"></script>
    <script src="assets/js/bootstrap.min.js"></script>
    <script src="assets/js/material.min.js"></script>
    <script src="assets/js/ripples.min.js"></script>
    <script src="assets/js/jquery.mCustomScrollbar.concat.min.js"></script>
    <script src="assets/js/main.js"></script>
    <script src="assets/js/validaciones/validarEstudiante.js"></script>

    <script src="https://kit.fontawesome.com/2c36e9b7b1.js"
            crossorigin="anonymous"></script>

    <script>

        $.material.init();

        function cambiar() {

            var archivo = document.getElementById('file-upload').files[0];

            if (archivo) {
                document.getElementById('info').innerHTML = archivo.name;
            }

        }

        // Mostrar automáticamente el nombre y apellido
        // según el estudiante seleccionado.
        function mostrarEstudiante() {

            var seleccion = document.getElementById("estu");
            var opcion = seleccion.options[seleccion.selectedIndex];

            document.getElementById("nombreEstu").value =
                opcion.getAttribute("data-nombre") || "";

            document.getElementById("apellidoEstu").value =
                opcion.getAttribute("data-apellido") || "";

        }

    </script>

</body>
</html>

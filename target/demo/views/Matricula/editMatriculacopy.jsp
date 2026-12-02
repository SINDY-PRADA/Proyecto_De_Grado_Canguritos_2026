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

            <div class="full-box text-uppercase text-center text-titles dashboard-sideBar-title">
                Canguritos Kindergarten
                <i class="zmdi zmdi-close btn-menu-dashboard visible-xs"></i>
            </div>

            <!-- Información del estudiante -->
            <div class="full-box dashboard-sideBar-UserInfo">
                <figure class="full-box">
                    <img src="assets/img/LogoUser.png" alt="UserIcon">

                    <figcaption class="text-center text-titles">
                        <c:if test="${not empty listar}">
                            ${listar[0].nombreEstudiante} ${listar[0].apellidoEstudiante}
                        </c:if>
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

            <!-- Menú -->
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

    <!-- Contenido -->
    <section class="full-box dashboard-contentPage">

        <nav class="full-box dashboard-Navbar">
            <ul class="full-box list-unstyled text-right">
                <li class="pull-left">
                    <a href="#!" class="btn-menu-dashboard">
                        <i class="zmdi zmdi-more-vert"></i>
                    </a>
                </li>
            </ul>
        </nav>

        <div class="container-fluid">
            <div class="page-header">
                <h1 class="text-titles">
                    <i class="zmdi zmdi-account zmdi-hc-fw"></i>
                    Matrícula <small>Estudiante</small>
                </h1>
            </div>
        </div>

        <div class="container-fluid">
            <div class="row">
                <div class="col-xs-12">

                    <ul class="nav nav-tabs" style="margin-bottom: 15px;">
                        <li>
                            <a href="matricula?accion=añadirMatricula" style="text-decoration:none">Agregar</a>
                        </li>

                        <li>
                            <a href="matricula?accion=consultarMatriculaEst" style="text-decoration:none">Consultar</a>
                        </li>
                    </ul>

                    <div id="myTabContent" class="tab-content">
                        <div class="tab-pane fade active in">

                            <div class="container-fluid">
                                <div class="row">
                                    <div class="formulario__grupo-input">

                                        <c:forEach var="matriculaLists" items="${matriculaLists}">

                                            <form action="matricula"
                                                  method="POST"
                                                  enctype="multipart/form-data"
                                                  class="formulario"
                                                  id="formulario">

                                                <!-- Datos que necesita el controlador -->
                                                <input type="hidden"
                                                       name="idMatricula"
                                                       value="${matriculaLists.idMatricula}">

                                                <input type="hidden"
                                                       name="fechaMatricula"
                                                       value="${matriculaLists.fechaMatricula}">

                                                <input type="hidden"
                                                       name="estu"
                                                       value="${matriculaLists.idEstudiante}">

                                                <input type="hidden"
                                                       name="estadoMatricula"
                                                       value="${matriculaLists.estadoMatricula}">

                                                <!-- Nombre -->
                                                <div class="formulario__grupo" id="grupo__nombreEstudiante">
                                                    <label for="nombreEstu" class="formulario__label">
                                                        Nombre Estudiante
                                                    </label>

                                                    <div class="formulario__grupo-input">
                                                        <input type="text"
                                                               class="formulario__input"
                                                               name="nombreEstu"
                                                               id="nombreEstu"
                                                               value="${matriculaLists.nombreEstu}"
                                                               readonly>
                                                    </div>
                                                </div>

                                                <!-- Apellido -->
                                                <div class="formulario__grupo" id="grupo__apellidoEstudiante">
                                                    <label for="apellidoEstu" class="formulario__label">
                                                        Apellido Estudiante
                                                    </label>

                                                    <div class="formulario__grupo-input">
                                                        <input type="text"
                                                               class="formulario__input"
                                                               name="apellidoEstu"
                                                               id="apellidoEstu"
                                                               value="${matriculaLists.apellidoEstu}"
                                                               readonly>
                                                    </div>
                                                </div>

                                                <!-- Archivo PDF -->
                                                <div class="formulario__grupo">
                                                    <label class="formulario__label">
                                                        Archivo PDF
                                                    </label>

                                                    <label for="file-upload" class="subir">
                                                        <i class="fas fa-cloud-upload-alt"></i>
                                                        Subir archivo
                                                    </label>

                                                    <input type="file"
                                                           id="file-upload"
                                                           name="Archivo"
                                                           accept="application/pdf"
                                                           onchange="cambiar()"
                                                           style="display: none;">

                                                    <div id="info">
                                                        Si no seleccionas otro archivo, se conservará el PDF actual.
                                                    </div>
                                                </div>

                                                <!-- Observación del acudiente -->
                                                <div class="formulario__grupo">
                                                    <label class="formulario__label">
                                                        Observación del acudiente
                                                    </label>

                                                    <div class="formulario__grupo-input">
                                                        <input type="text"
                                                               class="formulario__input"
                                                               name="observacionEstudiante"
                                                               id="observacionEstudiante"
                                                               value="${matriculaLists.observacionEstu}">
                                                    </div>
                                                </div>

                                                <!-- Observación de la rectora -->
                                                <div class="formulario__grupo">
                                                    <label class="formulario__label">
                                                        Observación de la Rectora
                                                    </label>

                                                    <div class="formulario__grupo-input">
                                                        <input type="text"
                                                               class="formulario__input"
                                                               name="observacionRectora"
                                                               id="observacionRectora"
                                                               value="${matriculaLists.observacionRectora}"
                                                               readonly>
                                                    </div>
                                                </div>

                                                <!-- Año de matrícula -->
                                                <div class="formulario__grupo">
                                                    <label class="formulario__label">
                                                        Año de matrícula
                                                    </label>

                                                    <div class="formulario__grupo-input">
                                                        <input type="number"
                                                               class="formulario__input"
                                                               name="anoMatricula"
                                                               id="anoMatricula"
                                                               value="${matriculaLists.anoMatricula}"
                                                               readonly>
                                                    </div>
                                                </div>

                                                <!-- Grado -->
                                                <div class="formulario__grupo">
                                                    <label class="formulario__label">
                                                        Grado
                                                    </label>

                                                    <div class="formulario__grupo-input">
                                                        <input type="text"
                                                               class="formulario__input"
                                                               name="gradoMatricula"
                                                               id="gradoMatricula"
                                                               value="${matriculaLists.gradoMatricula}"
                                                               readonly>
                                                    </div>
                                                </div>

                                                <br>

                                                <div class="formulario__grupo formulario__grupo-btn-enviar">
                                                    <button type="submit"
                                                            class="btn btn-info btn-raised btn-sm"
                                                            name="accion"
                                                            value="actualizarMatriculaEst"
                                                            style="height: 40px;"
                                                            onclick="return ConfirmEdicion();">

                                                        <i class="zmdi zmdi-floppy"></i>
                                                        EDITAR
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
    <script src="assets/js/validaciones/validarEstudiante.js"></script>
    <script src="assets/js/jquery.mCustomScrollbar.concat.min.js"></script>
    <script src="assets/js/main.js"></script>

    <script>
        $.material.init();

        function cambiar() {
            var archivo = document.getElementById('file-upload').files[0];

            if (archivo) {
                document.getElementById('info').innerHTML = archivo.name;
            }
        }
    </script>

</body>
</html>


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

    <!-- Función para editar -->
    <script>
        function Editar(id) {
            swal({
                title: "¿Está seguro que desea editar?",
                text: "Será redireccionado al formulario de edición.",
                icon: "warning",
                buttons: true,
                dangerMode: true,
            })
            .then((OK) => {
                if (OK) {
                    location.href = "estudiante?accion=editarEstudiante&idEstudiante=" + id;
                } else {
                    swal("Se ha cancelado la operación", {
                        icon: "error",
                    });
                }
            });
        }
    </script>

    <!-- Función para eliminar -->
    <script>
        function Eliminar(id) {
            swal({
                title: "¿Está seguro que desea eliminar?",
                text: "Se intentará eliminar el estudiante seleccionado.",
                icon: "warning",
                buttons: true,
                dangerMode: true,
            })
            .then((OK) => {
                if (OK) {
                    // Ejecutar la eliminación una sola vez
                    location.href = "estudiante?accion=eliminarEstudiante&idEstudiante=" + id;
                } else {
                    swal("Se ha cancelado la operación", {
                        icon: "error",
                    });
                }
            });
        }
    </script>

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
                            <i class="zmdi zmdi-power" action="sesion" method="POST"></i>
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

    <!-- Página de contenido -->
    <section class="full-box dashboard-contentPage">

        <!-- Barra superior -->
        <nav class="full-box dashboard-Navbar">
            <ul class="full-box list-unstyled text-right">
                <li class="pull-left">
                    <a href="#!" class="btn-menu-dashboard">
                        <i class="zmdi zmdi-more-vert"></i>
                    </a>
                </li>
            </ul>
        </nav>

        <!-- Título -->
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

            <!-- Mensaje de eliminación exitosa -->
            <c:if test="${not empty sessionScope.mensajeEstudiante}">
                <div class="alert alert-success text-center">
                    <strong>${sessionScope.mensajeEstudiante}</strong>
                </div>
                <c:remove var="mensajeEstudiante" scope="session"/>
            </c:if>

            <!-- Mensaje de error al eliminar -->
            <c:if test="${not empty sessionScope.errorEstudiante}">
                <div class="alert alert-danger text-center">
                    <strong>${sessionScope.errorEstudiante}</strong>
                </div>
                <c:remove var="errorEstudiante" scope="session"/>
            </c:if>

            <div class="row">
                <div class="col-xs-12">

                    <!-- Pestañas -->
                    <ul class="nav nav-tabs" style="margin-bottom: 15px;">

                        <li>
                            <a href="estudiante?accion=añadirEstudiante" style="text-decoration:none">
                                Agregar
                            </a>
                        </li>

                        <li>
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
                        <div class="tab-pane fade active in" id="consultarEstudiante">

                            <div class="table-responsive">

                                <table class="table table-hover text-center">

                                    <thead>
                                        <tr>
                                            <th class="text-center">No. Estudiante</th>
                                            <th class="text-center">Nombre</th>
                                            <th class="text-center">Apellido</th>
                                            <th class="text-center">Tipo Documento</th>
                                            <th class="text-center">Documento</th>
                                            <th class="text-center">Fecha Nacimiento</th>
                                            <th class="text-center">Rh</th>
                                            <th class="text-center">Ciudad Nacimiento</th>
                                            <th class="text-center">Dirección</th>
                                            <th class="text-center">Sexo</th>
                                            <th class="text-center">Estado</th>
                                            <th class="text-center">Cambiar Estado</th>
                                            <th class="text-center">Acción</th>
                                        </tr>
                                    </thead>

                                    <tbody>

                                        <c:forEach var="estudianteList" items="${listar}">

                                            <tr>

                                                <td>${estudianteList.getIdEstudiante()}</td>
                                                <td>${estudianteList.getNombreEstudiante()}</td>
                                                <td>${estudianteList.getApellidoEstudiante()}</td>
                                                <td>${estudianteList.getTipoDocumento()}</td>
                                                <td>${estudianteList.getDocumentoEstudiante()}</td>
                                                <td>${estudianteList.getFechaNacimiento()}</td>
                                                <td>${estudianteList.getRhEstudiante()}</td>
                                                <td>${estudianteList.getCiudadNacimiento()}</td>
                                                <td>${estudianteList.getDireccionEstudiante()}</td>
                                                <td>${estudianteList.getSexoEstudiante()}</td>

                                                <!-- Estado del estudiante -->
                                                <td>
                                                    <c:if test="${estudianteList.getEstadoEstudiante() == true}">
                                                        <span>Activo</span>
                                                    </c:if>

                                                    <c:if test="${estudianteList.getEstadoEstudiante() == false}">
                                                        <span>Inactivo</span>
                                                    </c:if>
                                                </td>

                                                <!-- Cambiar estado -->
                                                <td>

                                                    <c:if test="${estudianteList.getEstadoEstudiante() == false}">
                                                        <a href="estudiante?accion=estado&idEstudiante=${estudianteList.getIdEstudiante()}&estadoEstudiante=true"
                                                           class="activar"
                                                           style="text-decoration:none">
                                                            <span>Activar</span>
                                                        </a>
                                                    </c:if>

                                                    <c:if test="${estudianteList.getEstadoEstudiante() == true}">
                                                        <a href="estudiante?accion=estado&idEstudiante=${estudianteList.getIdEstudiante()}&estadoEstudiante=false"
                                                           class="inactivar"
                                                           style="text-decoration:none">
                                                            <span>Inactivar</span>
                                                        </a>
                                                    </c:if>

                                                </td>

                                                <!-- Acciones -->
                                                <td>
                                                    <div>

                                                        <!-- Editar -->
                                                        <a href="javascript:void(0);"
                                                           onclick="Editar(${estudianteList.getIdEstudiante()})">
                                                            <img src="assets/img/Editar.png"
                                                                 style="width: 25px;"
                                                                 alt="Editar">
                                                        </a>

                                                        <!-- Eliminar -->
                                                        <a href="javascript:void(0);"
                                                           onclick="Eliminar(${estudianteList.getIdEstudiante()})">
                                                            <img src="assets/img/eliminar.png"
                                                                 style="width: 25px;"
                                                                 alt="Eliminar">
                                                        </a>

                                                    </div>
                                                </td>

                                            </tr>

                                        </c:forEach>

                                    </tbody>

                                </table>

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
    <script src="assets/js/sweetalert.min.js"></script>

    <script>
        $.material.init();
    </script>

</body>
</html>

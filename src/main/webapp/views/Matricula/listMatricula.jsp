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
    <link href="https://cdn.jsdelivr.net/npm/alertifyjs@1.11.0/build/css/alertify.min.css" rel="stylesheet"/>
    <link href="assets/img/canguro.png" rel="icon">
</head>

<body>

<script>
function Editar(id) {
    swal({
        title: "¿Está seguro que desea editar?",
        text: "El registro se editará",
        icon: "warning",
        buttons: true,
        dangerMode: true,
    })
    .then((OK) => {
        if (OK) {
            location.href = "matricula?accion=editarMatricula&idMatricula=" + id;
        } else {
            swal("Se ha cancelado la operación", {
                icon: "error",
            });
        }
    });
}
</script>

<!-- SIDEBAR -->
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
					<li>
					</li>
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

<!-- CONTENIDO -->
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
                Matrículas
                <small>Administrador</small>
            </h1>
        </div>
    </div>

    <div class="container-fluid">
        <div class="row">

            <div class="col-xs-12">

                <ul class="nav nav-tabs" style="margin-bottom: 15px;">

                    <li>
                        <a href="matricula?accion=editarMatricula" style="text-decoration:none">
                            Editar
                        </a>
                    </li>

                    <li>
                        <a href="matricula?accion=consultarMatricula" style="text-decoration:none">
                            Consultar
                        </a>
                    </li>

                </ul>

                <div id="myTabContent" class="tab-content">
                    <div class="tab-pane fade active in" id="consultarMatricula">

                        <div class="table-responsive">

                            <table class="table table-hover text-center">

                                <thead>
                                    <tr>
                                        <th class="text-center">No. Matrícula</th>
                                        <th class="text-center">Fecha - Hora</th>
                                        <th class="text-center">Nombre Estudiante</th>
                                        <th class="text-center">Apellido Estudiante</th>
                                        <th class="text-center">Archivo PDF</th>
                                        <th class="text-center">Observación Estudiante</th>
                                        <th class="text-center">Observación Rectora</th>
                                        <th class="text-center">Año Matrícula</th>
                                        <th class="text-center">Grado</th>
                                        <th class="text-center">Estado</th>
                                        <th class="text-center">Acción</th>
                                    </tr>
                                </thead>

                                <tbody>

                                    <c:forEach var="matriculaLists" items="${listar}">

                                        <tr>

                                            <td>${matriculaLists.idMatricula}</td>

                                            <td>${matriculaLists.fechaMatricula.substring(8,10)}/${matriculaLists.fechaMatricula.substring(5,7)}/${matriculaLists.fechaMatricula.substring(0,4)}
                                                <br>
                                                <small>
                                                    ${matriculaLists.fechaMatricula.substring(11,16)}
                                                </small>
                                            </td>
                                            

                                            <td>${matriculaLists.nombreEstu}</td>

                                            <td>${matriculaLists.apellidoEstu}</td>

                                            <!-- PDF -->
                                            <td>
                                                <c:choose>
                                                    <c:when test="${not empty matriculaLists.archivo}">

                                                        <a href="verPDFMatricula?idMatricula=${matriculaLists.idMatricula}"
                                                           target="_blank"
                                                           title="Ver PDF"
                                                           style="text-decoration:none;">

                                                            <i class="zmdi zmdi-file-text"></i>
                                                            Ver PDF
                                                        </a>

                                                        <br>

                                                    </c:when>

                                                    <c:otherwise>
                                                        Sin archivo
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>

                                            <td>${matriculaLists.observacionEstu}</td>

                                            <td>${matriculaLists.observacionRectora}</td>

                                            <td>${matriculaLists.anoMatricula}</td>

                                            <td>${matriculaLists.gradoMatricula}</td>

                                            <td>${matriculaLists.estadoMatricula}</td>

                                            <td>

                                                <div>

                                                    <a href="javascript:void(0)"
                                                       onclick="Editar(${matriculaLists.idMatricula})"
                                                       title="Editar matrícula">

                                                        <img src="assets/img/Editar.png"
                                                             style="width: 25px;"
                                                             alt="Editar">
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

<!-- SCRIPTS -->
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

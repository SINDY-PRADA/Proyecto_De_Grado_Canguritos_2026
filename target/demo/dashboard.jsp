
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page session="true" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@include file="Sesion/sesion.jsp" %>

<!DOCTYPE html>
<html lang="es">

<head>
    <title>Canguritos Kindergarten</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <link rel="stylesheet" href="assets/css/main.css">

    <!-- Favicons -->
    <link href="assets/img/canguro.png" rel="icon">
</head>

<body>

    <!-- BARRA LATERAL -->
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


    <!-- CONTENIDO PRINCIPAL -->
    <section class="full-box dashboard-contentPage">

        <!-- BARRA SUPERIOR -->
        <nav class="full-box dashboard-Navbar">

            <ul class="full-box list-unstyled text-right">

                <li class="pull-left">
                    <a href="#!" class="btn-menu-dashboard">
                        <i class="zmdi zmdi-more-vert"></i>
                    </a>
                </li>
            </ul>
        </nav>


        <!-- ENCABEZADO -->
        <div class="container-fluid">

            <div class="page-header">

                <h1 class="text-titles">
                    
                    PANEL ADMINISTRATIVO
                </h1>

            </div>

            <p>
                Desde este espacio podrás gestionar y supervisar los diferentes
                procesos administrativos del jardín infantil, realizar el
                seguimiento de las matrículas y consultar la información de
                estudiantes y acudientes.
            </p>

        </div>


        <!-- INDICADORES DE MATRÍCULA -->
        <div class="container-fluid">

            <div class="row">

                <!-- TOTAL DE SOLICITUDES -->
                <div class="col-xs-12 col-sm-6 col-md-3">

                    <div class="panel panel-info">

                        <div class="panel-heading">
                            <h3 class="panel-title">
                                Solicitudes recibidas
                            </h3>
                        </div>

                        <div class="panel-body">

                            <h2>${total}</h2>

                            <p>Total de matrículas registradas</p>

                        </div>

                    </div>

                </div>


<!-- EN REVISIÓN -->
<div class="col-xs-12 col-sm-6 col-md-3">

    <div class="panel panel-warning" style="border-color: #e0ad32;">

        <div class="panel-heading"
             style="background-color: #e6b93f; border-color: #e0ad32; color: #ffffff;">

                        <h3 class="panel-title">
                            En revisión
                        </h3>

                    </div>

                    <div class="panel-body">

                        <h2>${enRevision}</h2>

                        <p>Pendientes de revisión</p>

                    </div>

                </div>

            </div>
                <!-- APROBADAS -->
                <div class="col-xs-12 col-sm-6 col-md-3">

                    <div class="panel panel-success">

                        <div class="panel-heading">
                            <h3 class="panel-title">
                                Aprobadas
                            </h3>
                        </div>

                        <div class="panel-body">

                            <h2>${aprobadas}</h2>

                            <p>Matrículas aprobadas</p>

                        </div>

                    </div>

                </div>


                <!-- RECHAZADAS -->
                <div class="col-xs-12 col-sm-6 col-md-3">

                    <div class="panel panel-danger">

                        <div class="panel-heading">
                            <h3 class="panel-title">
                                Rechazadas
                            </h3>
                        </div>

                        <div class="panel-body">

                            <h2>${rechazadas}</h2>

                            <p>Matrículas rechazadas</p>

                        </div>

                    </div>

                </div>

            </div>

        </div>


        <!-- TABLA DE ÚLTIMAS SOLICITUDES -->
        <div class="container-fluid">

            <div class="page-header">

                <h2 class="text-titles">
                    Últimas solicitudes recibidas
                </h2>

            </div>

            <div class="table-responsive">

                <table class="table table-striped table-bordered">

                    <thead>

                        <tr>
                            <th>N.º</th>
                            <th>Estudiante</th>
                            <th>Fecha de solicitud</th>
                            <th>Año</th>
                            <th>Grado</th>
                            <th>Estado</th>
                        </tr>

                    </thead>

                    <tbody>

                        <c:forEach var="matricula" items="${ultimas}">

                            <tr>

                                <td>${matricula.idMatricula}</td>

                                <td>
                                    ${matricula.nombreEstu}
                                    ${matricula.apellidoEstu}
                                </td>

                                <td>${matricula.fechaMatricula}</td>

                                <td>${matricula.anoMatricula}</td>

                                <td>${matricula.gradoMatricula}</td>

                                <td>

                                    <c:choose>

                                        <c:when test="${matricula.estadoMatricula == 'En revision'}">
                                            <span class="label" style="background-color: #e6b93f; color: #ffffff;">
                                                En revisión
                                            </span>
                                        </c:when>

                                        <c:when test="${matricula.estadoMatricula == 'Aprobada'}">
                                            <span class="label label-success">
                                                Aprobada
                                            </span>
                                        </c:when>

                                        <c:when test="${matricula.estadoMatricula == 'Rechazada'}">
                                            <span class="label label-danger">
                                                Rechazada
                                            </span>
                                        </c:when>

                                        <c:otherwise>
                                            ${matricula.estadoMatricula}
                                        </c:otherwise>

                                    </c:choose>

                                </td>

                            </tr>

                        </c:forEach>


                        <!-- MENSAJE CUANDO NO HAY MATRÍCULAS -->
                        <c:if test="${empty ultimas}">

                            <tr>

                                <td colspan="6" class="text-center">
                                    Todavía no hay solicitudes de matrícula registradas.
                                </td>

                            </tr>

                        </c:if>

                    </tbody>

                </table>

            </div>


            <!-- BOTÓN PARA VER TODAS LAS MATRÍCULAS -->
            <a href="matricula?accion=consultarMatricula"
               class="btn btn-info">

                Ver todas las matrículas

            </a>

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

    <script>
        $.material.init();
    </script>

</body>
</html>
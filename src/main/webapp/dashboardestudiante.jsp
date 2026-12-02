
<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page session="true" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@include file="Sesion/sesion.jsp" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <title>Canguritos Kindergarten</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="assets/css/main.css">
    <link href="assets/img/canguro.png" rel="icon">

    <style>
        .welcome-card {
            background: linear-gradient(135deg, #ffffff, #f0f7ff);
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07);
        }

        .welcome-card h2 {
            color: #25476a;
            font-weight: bold;
            margin-top: 0;
        }

        .welcome-card p {
            color: #64748b;
            font-size: 20px;
            margin-bottom: 0;
        }

        .section-title {
            color: #25476a;
            font-weight: bold;
            margin: 25px 0 15px;
        }

        .status-card {
            border-radius: 12px;
            padding: 22px;
            margin-bottom: 20px;
            box-shadow: 0 3px 10px rgba(65, 120, 160, 0.08);
            border-left: 5px solid;
        }

        /* EN REVISIÓN */
        .card-revision {
            background: #fff9e9;
            border-left-color: #e6b93f;
        }

        /* APROBADA */
        .card-aprobada {
            background: #eff9f1;
            border-left-color: #82c995;
        }

        /* RECHAZADA */
        .card-rechazada {
            background: #fff1f1;
            border-left-color: #e69a9a;
        }

        .status-card h4 {
            color: #25476a;
            font-weight: bold;
            margin-top: 0;
        }

        .status-card p {
            color: #64748b;
            margin-bottom: 8px;
        }

        .status-badge {
            display: inline-block;
            padding: 7px 13px;
            border-radius: 20px;
            font-weight: bold;
            font-size: 12px;
        }

        .status-revision {
            background: #fff3cd;
            color: #856404;
        }

        .status-aprobada {
            background: #d4edda;
            color: #155724;
        }

        .status-rechazada {
            background: #f8d7da;
            color: #721c24;
        }

        .status-default {
            background: #e2e8f0;
            color: #475569;
        }

        .observation {
            background: #f1f7fc;
            border-radius: 8px;
            padding: 12px;
            margin-top: 12px;
            color: #475569;
        }

        .empty-card {
            background: #fff;
            border-radius: 10px;
            padding: 25px;
            text-align: center;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07);
            color: #64748b;
        }

        .sidebar-option img {
            width: 20px;
            height: 20px;
            margin-right: 8px;
            vertical-align: middle;
        }

        .sidebar-option a {
            display: flex;
            align-items: center;
        }

        .dashboard-Navbar a {
            text-decoration: none;
        }
    </style>
</head>

<body>

    <!-- BARRA LATERAL -->
    <section class="full-box cover dashboard-sideBar">

        <div class="full-box dashboard-sideBar-bg btn-menu-dashboard"></div>

        <div class="full-box dashboard-sideBar-ct">

            <!-- TÍTULO -->
            <div class="full-box text-uppercase text-center text-titles dashboard-sideBar-title">
                Canguritos Kindergarten
                <i class="zmdi zmdi-close btn-menu-dashboard visible-xs"></i>
            </div>

            <!-- INFORMACIÓN DEL ESTUDIANTE -->
            <div class="full-box dashboard-sideBar-UserInfo">
                <figure class="full-box">
                    <img src="assets/img/LogoUser.png" alt="Usuario">

                    <figcaption class="text-center text-titles">
                        <c:choose>
                            <c:when test="${not empty listar}">
                                ${listar[0].nombreEstudiante}
                                ${listar[0].apellidoEstudiante}
                            </c:when>
                            <c:otherwise>
                                Acudiente
                            </c:otherwise>
                        </c:choose>
                    </figcaption>
                </figure>

                <ul class="full-box list-unstyled text-center">
                    <li>
                        <a href="index.jsp" class="btn-exit-system" title="Cerrar sesión">
                            <i class="zmdi zmdi-power"></i>
                        </a>
                    </li>
                </ul>
            </div>

            <!-- MENÚ -->
            <ul class="list-unstyled full-box dashboard-sideBar-Menu">

                <!-- INICIO -->
                <li>
                    <a href="estudiante?accion=dashboardAcudiente"> 
                        <i class="zmdi zmdi-home zmdi-hc-fw"></i>
                        Inicio
                    </a>
                </li>

                <!-- FUNCIONALIDADES -->
                <li>
                    <a href="#" class="btn-sideBar-SubMenu">
                        <i class="zmdi zmdi-case zmdi-hc-fw"></i>
                        Funcionalidades
                    </a>

                    <ul class="list-unstyled full-box">

                        <li class="sidebar-option">
                            <a href="matricula?accion=consultarMatriculaEst">
                                <i class="zmdi zmdi-assignment zmdi-hc-fw"></i>
                                Crear Matrícula
                            </a>
                        </li>

                        <li class="sidebar-option">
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
                    PANEL DEL ESTUDIANTE
                </h1>
            </div>

            <!-- BIENVENIDA -->
            <div class="welcome-card">
                <p>
                    Desde este espacio podrás consultar la información de tu
                    estudiante, realizar el envío de documentos y hacer
                    seguimiento al estado de tus solicitudes de matrícula.
                </p>
            </div>

            <!-- SEGUIMIENTO DE MATRÍCULAS -->
            <h3 class="section-title">
                <i class="zmdi zmdi-assignment-check"></i>
                Seguimiento de matrículas
            </h3>

            <c:choose>

                <c:when test="${not empty matriculas}">

                    <c:forEach var="matricula" items="${matriculas}">

                        <div class="status-card
                        ${matricula.estadoMatricula eq 'En revision' ? 'card-revision' :
                        matricula.estadoMatricula eq 'Aprobada' ? 'card-aprobada' :
                        matricula.estadoMatricula eq 'Rechazada' ? 'card-rechazada' : ''}">

                            <h4>
                                <i class="zmdi zmdi-account-circle"></i>
                                ${matricula.nombreEstu}
                                ${matricula.apellidoEstu}
                            </h4>

                            <p>
                                <strong>Año de matrícula:</strong>
                                ${matricula.anoMatricula}
                            </p>

                            <p>
                                <strong>Grado solicitado:</strong>
                                ${matricula.gradoMatricula}
                            </p>

                            <p>
                                <strong>Fecha de solicitud:</strong>
                                ${matricula.fechaMatricula.substring(8,10)}/${matricula.fechaMatricula.substring(5,7)}/${matricula.fechaMatricula.substring(0,4)}
                            </p>

                            <p>
                                <strong>Estado de la solicitud:</strong>

                                <c:choose>

                                    <c:when test="${matricula.estadoMatricula eq 'En revision'}">
                                        <span class="status-badge status-revision">
                                            EN REVISIÓN
                                        </span>
                                        <p>
                                            Tu solicitud está siendo revisada
                                            por la institución.
                                        </p>
                                    </c:when>

                                    <c:when test="${matricula.estadoMatricula eq 'Aprobada'}">
                                        <span class="status-badge status-aprobada">
                                            APROBADA
                                        </span>
                                        <p>
                                            ¡Tu solicitud de matrícula ha sido
                                            aprobada!
                                        </p>
                                    </c:when>

                                    <c:when test="${matricula.estadoMatricula eq 'Rechazada'}">
                                        <span class="status-badge status-rechazada">
                                            RECHAZADA
                                        </span>
                                        <p>
                                            Tu solicitud no fue aprobada.
                                            Consulta la observación de la institución.
                                        </p>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="status-badge status-default">
                                            ${matricula.estadoMatricula}
                                        </span>
                                    </c:otherwise>

                                </c:choose>

                            </p>

                            <c:if test="${not empty matricula.observacionRectora}">
                                <div class="observation">
                                    <strong>
                                        <i class="zmdi zmdi-comment-text"></i>
                                        Observación de la rectora:
                                    </strong>

                                    <p>
                                        ${matricula.observacionRectora}
                                    </p>
                                </div>
                            </c:if>

                        </div>

                    </c:forEach>

                </c:when>

                <c:otherwise>

                    <div class="empty-card">
                        <i class="zmdi zmdi-info-outline"
                           style="font-size: 35px;"></i>

                        <h4>No tienes solicitudes de matrícula registradas</h4>

                        <p>
                            Cuando realices una solicitud de matrícula,
                            podrás consultar aquí su estado y las observaciones
                            de la institución.
                        </p>
                    </div>

                </c:otherwise>

            </c:choose>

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

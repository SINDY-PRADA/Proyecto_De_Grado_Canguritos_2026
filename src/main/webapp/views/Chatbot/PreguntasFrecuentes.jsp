<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Preguntas frecuentes - Canguritos Kindergarten</title>

    <link rel="stylesheet" href="assets/css/main.css">
    <link href="assets/img/canguro.png" rel="icon">
</head>

<body>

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

<!-- CONTENIDO PRINCIPAL -->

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
                <i class="zmdi zmdi-comment-list zmdi-hc-fw"></i>
                GESTIÓN DE PREGUNTAS FRECUENTES
            </h1>
        </div>

        <p>
            Desde este espacio podrás administrar las preguntas y respuestas
            que utiliza el asistente virtual de Canguritos Kindergarten.
        </p>

    </div>

    <!-- MENSAJES -->

    <div class="container-fluid">

        <c:if test="${param.mensaje == 'registrado'}">
            <div class="alert alert-success">
                La pregunta frecuente se registró correctamente.
            </div>
        </c:if>

        <c:if test="${param.mensaje == 'actualizado'}">
            <div class="alert alert-success">
                La pregunta frecuente se actualizó correctamente.
            </div>
        </c:if>

        <c:if test="${param.mensaje == 'desactivado'}">
            <div class="alert alert-success">
                La pregunta frecuente se desactivó correctamente.
            </div>
        </c:if>

        <c:if test="${not empty param.error}">
            <div class="alert alert-danger">
                No fue posible completar la operación. Verifica los datos e inténtalo nuevamente.
            </div>
        </c:if>

    </div>

    <!-- BOTÓN REGISTRAR -->

    <div class="container-fluid">
        <div class="text-right" style="margin-bottom: 20px;">
            <a href="preguntasFrecuentes?accion=nuevo"
               class="btn btn-info">
                <i class="zmdi zmdi-plus"></i>
                Registrar pregunta
            </a>
        </div>
    </div>

    <!-- TABLA DE PREGUNTAS -->

    <div class="container-fluid">

        <div class="table-responsive">

            <table class="table table-striped table-bordered">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Pregunta</th>
                        <th>Respuesta</th>
                        <th>Categoría</th>
                        <th>Palabras clave</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="pregunta" items="${preguntas}">

                        <tr>

                            <td>${pregunta.idPregunta}</td>

                            <td>${pregunta.pregunta}</td>

                            <td>${pregunta.respuesta}</td>

                            <td>${pregunta.categoria}</td>

                            <td>${pregunta.palabrasClave}</td>

                            <td>
                                <c:choose>
                                    <c:when test="${pregunta.estado == 1}">
                                        <span class="label label-success">
                                            Activa
                                        </span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="label label-danger">
                                            Inactiva
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>

                                <a href="preguntasFrecuentes?accion=editar&idPregunta=${pregunta.idPregunta}"
                                   class="btn btn-warning btn-sm"
                                   title="Editar">
                                    <img src="assets/img/Editar.png" style="width: 20px;"></a>
                                </a>

                                <c:if test="${pregunta.estado == 1}">

                                    <form action="preguntasFrecuentes"
                                          method="POST"
                                          style="display:inline;"
                                          onsubmit="return confirm('¿Estás seguro de desactivar esta pregunta?');">

                                        <input type="hidden"
                                               name="accion"
                                               value="desactivar">

                                        <input type="hidden"
                                               name="idPregunta"
                                               value="${pregunta.idPregunta}">

                                        <button type="submit"
                                                class="btn btn-danger btn-sm"
                                                title="Desactivar">
                                            <img src="assets/img/desactivar.png" style="width: 20px;"></a>
                                        </button>

                                    </form>

                                </c:if>

                            </td>

                        </tr>

                    </c:forEach>

                    <c:if test="${empty preguntas}">
                        <tr>
                            <td colspan="7" class="text-center">
                                No hay preguntas frecuentes registradas.
                            </td>
                        </tr>
                    </c:if>

                </tbody>

            </table>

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

<script>
    $.material.init();
</script>

</body>
</html>
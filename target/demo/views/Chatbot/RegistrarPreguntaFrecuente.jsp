
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Registrar pregunta frecuente - Canguritos Kindergarten</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/main.css">
    <link href="${pageContext.request.contextPath}/assets/img/canguro.png" rel="icon">

    <!-- ESTILOS DEL FORMULARIO -->
    <style>

        /* Contenedor de la tarjeta */
        .faq-form-container {
            max-width: 780px;
            width: 100%;
            margin: 25px auto 45px;
            padding: 0 20px;
            box-sizing: border-box;
        }

        /* Tarjeta principal */
        .faq-form-container .panel {
            background: #ffffff;
            border: none;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.09);
        }

        /* Encabezado de la tarjeta */
        .faq-form-container .panel-heading {
            background: #ffffff;
            padding: 22px 28px;
            border-bottom: 1px solid #edf0f4;
        }

        .faq-form-container .panel-title {
            color: #263b59;
            font-size: 18px;
            font-weight: 600;
        }

        /* Cuerpo de la tarjeta */
        .faq-form-container .panel-body {
            padding: 30px;
        }

        /* Espacio entre campos */
        .faq-form-container .form-group {
            margin-bottom: 24px;
        }

        /* Etiquetas */
        .faq-form-container label {
            display: block;
            color: #34445b;
            font-weight: 600;
            margin-bottom: 9px;
        }

        /* Campos */
        .faq-form-container .form-control {
            width: 100%;
            min-height: 43px;
            border: 1px solid #dce2ea;
            border-radius: 7px;
            box-shadow: none;
            padding: 10px 13px;
            box-sizing: border-box;
            font-size: 14px;
        }

        /* Áreas de texto */
        .faq-form-container textarea.form-control {
            min-height: 110px;
            resize: vertical;
        }

        /* Mantener los campos sin cambio de color al seleccionarlos */
        .faq-form-container .form-control:focus,
        .faq-form-container .form-control:active,
        .faq-form-container .form-control:focus-visible {
            border: 1px solid #dce2ea !important;
            background-color: #ffffff !important;
            box-shadow: none !important;
            outline: none !important;
        }

        /* Evitar que las etiquetas cambien de color */
        .faq-form-container .form-group:focus-within label {
            color: #34445b !important;
        }

        /* Texto de ayuda */
        .faq-form-container .text-muted {
            display: block;
            margin-top: 8px;
            line-height: 1.5;
            font-size: 12px;
        }

        /* Separación de los botones */
        .faq-form-container .form-buttons {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
            border-top: 1px solid #edf0f4;
            padding-top: 22px;
            margin-top: 10px;
        }

        /* Botones */
        .faq-form-container .form-buttons .btn {
            border-radius: 6px;
            padding: 10px 18px;
            font-weight: 600;
        }

        /* Diseño adaptable */
        @media (max-width: 600px) {

            .faq-form-container {
                padding: 0 10px;
            }

            .faq-form-container .panel-body {
                padding: 20px;
            }

            .faq-form-container .panel-heading {
                padding: 18px 20px;
            }

            .faq-form-container .form-buttons {
                flex-direction: column;
                align-items: stretch;
            }

            .faq-form-container .form-buttons .btn {
                width: 100%;
            }
        }

    </style>

</head>

<body>

<!-- ========================================= -->
<!-- MENÚ LATERAL -->
<!-- ========================================= -->

<section class="full-box dashboard-sideBar">

    <div class="full-box dashboard-sideBar-bg"></div>

    <div class="full-box dashboard-sideBar-ct">

        <div class="full-box text-uppercase text-center text-titles dashboard-sideBar-title">
            Canguritos Kindergarten
            <i class="zmdi zmdi-close btn-menu-dashboard visible-xs"></i>
        </div>

        <div class="full-box dashboard-sideBar-UserInfo">

            <figure class="full-box">
                <img src="${pageContext.request.contextPath}/assets/img/avatar.jpg" alt="Usuario">

                <figcaption class="text-center text-titles">
                    Administrador
                </figcaption>
            </figure>

            <ul class="full-box list-unstyled text-center">
                <li>
                    <a href="${pageContext.request.contextPath}/index.jsp"
                       class="btn-exit-system">
                        <i class="zmdi zmdi-power"></i>
                    </a>
                </li>
            </ul>

        </div>

        <ul class="list-unstyled full-box dashboard-sideBar-Menu">

            <li>
                <a href="${pageContext.request.contextPath}/matricula?accion=dashboardAdmin">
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
                        <a href="${pageContext.request.contextPath}/matricula?accion=consultarMatricula">
                            <i class="zmdi zmdi-assignment zmdi-hc-fw"></i>
                            Matrículas
                        </a>
                    </li>

                    <li>
                        <a href="${pageContext.request.contextPath}/estudiante?accion=consultarEstudiante">
                            <i class="zmdi zmdi-accounts zmdi-hc-fw"></i>
                            Estudiantes
                        </a>
                    </li>

                    <li>
                        <a href="${pageContext.request.contextPath}/acudiente?accion=consultarAcudiente">
                            <i class="zmdi zmdi-account zmdi-hc-fw"></i>
                            Acudientes
                        </a>
                    </li>

                    <li>
                        <a href="${pageContext.request.contextPath}/usuario?accion=consultarUsuario">
                            <i class="zmdi zmdi-account-box zmdi-hc-fw"></i>
                            Usuarios
                        </a>
                    </li>

                    <li>
                        <a href="${pageContext.request.contextPath}/preguntasFrecuentes?accion=consultar">
                            <i class="zmdi zmdi-comment-list zmdi-hc-fw"></i>
                            Preguntas frecuentes
                        </a>
                    </li>

                </ul>

            </li>

        </ul>

    </div>

</section>

<!-- ========================================= -->
<!-- CONTENIDO PRINCIPAL -->
<!-- ========================================= -->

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
                <i class="zmdi zmdi-comment-text zmdi-hc-fw"></i>
                REGISTRAR PREGUNTA FRECUENTE
            </h1>

        </div>

        <p>
            Desde este espacio podrás registrar nuevas preguntas y respuestas
            para que el asistente virtual de Canguritos Kindergarten
            pueda brindar información a los padres.
        </p>

    </div>

    <!-- ========================================= -->
    <!-- FORMULARIO EN TARJETA -->
    <!-- ========================================= -->

    <div class="faq-form-container">

        <div class="panel panel-default">

            <div class="panel-heading">
                <h3 class="panel-title">
                    Información de la pregunta frecuente
                </h3>
            </div>

            <div class="panel-body">

                <!-- MENSAJES DE ERROR -->

                <c:if test="${param.error == 'campos'}">
                    <div class="alert alert-warning">
                        Debes completar los campos obligatorios.
                    </div>
                </c:if>

                <c:if test="${param.error == 'registro'}">
                    <div class="alert alert-danger">
                        No fue posible registrar la pregunta.
                        Verifica los datos e inténtalo nuevamente.
                    </div>
                </c:if>

                <!-- FORMULARIO -->

                <form action="${pageContext.request.contextPath}/preguntasFrecuentes"
                      method="POST">

                    <input type="hidden" name="accion" value="registrar">

                    <!-- PREGUNTA -->

                    <div class="form-group">

                        <label for="pregunta">
                            Pregunta *
                        </label>

                        <input type="text"
                               class="form-control"
                               id="pregunta"
                               name="pregunta"
                               maxlength="500"
                               placeholder="Ejemplo: ¿Qué documentos necesito para la matrícula?"
                               required>

                    </div>

                    <!-- RESPUESTA -->

                    <div class="form-group">

                        <label for="respuesta">
                            Respuesta *
                        </label>

                        <textarea class="form-control"
                                  id="respuesta"
                                  name="respuesta"
                                  rows="5"
                                  placeholder="Escribe aquí la respuesta que recibirá el padre..."
                                  required></textarea>

                    </div>

                    <!-- CATEGORÍA -->

                    <div class="form-group">

                        <label for="categoria">
                            Categoría
                        </label>

                        <select class="form-control"
                                id="categoria"
                                name="categoria">

                            <option value="">Selecciona una categoría</option>
                            <option value="Matrículas">Matrículas</option>
                            <option value="Documentación">Documentación</option>
                            <option value="Costos">Costos</option>
                            <option value="Horarios">Horarios</option>
                            <option value="Información general">Información general</option>
                            <option value="Otros">Otros</option>

                        </select>

                    </div>

                    <!-- PALABRAS CLAVE -->

                    <div class="form-group">

                        <label for="palabrasClave">
                            Palabras clave
                        </label>

                        <textarea class="form-control"
                                  id="palabrasClave"
                                  name="palabrasClave"
                                  rows="3"
                                  placeholder="documentos, requisitos, matrícula, inscripción"></textarea>

                        <small class="text-muted">
                            Escribe palabras relacionadas con la pregunta,
                            separadas por comas. Ayudarán al chatbot a
                            identificar las consultas de los padres.
                        </small>

                    </div>

                    <!-- BOTONES -->

                    <div class="form-buttons">

                        <a href="${pageContext.request.contextPath}/preguntasFrecuentes?accion=consultar"
                           class="btn btn-default">

                            <i class="zmdi zmdi-arrow-left"></i>
                            Volver

                        </a>

                        <button type="submit" class="btn btn-info">

                            <i class="zmdi zmdi-save"></i>
                            Guardar pregunta

                        </button>

                    </div>

                </form>

            </div>

        </div>

    </div>

</section>

<!-- ========================================= -->
<!-- SCRIPTS -->
<!-- ========================================= -->

<script src="${pageContext.request.contextPath}/assets/js/jquery-3.1.1.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/sweetalert2.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/bootstrap.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/material.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/ripples.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/jquery.mCustomScrollbar.concat.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/main.js"></script>

<script>
    $.material.init();
</script>

</body>
</html>

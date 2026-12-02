<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="es">

<head>
    <title>Canguritos Kindergarten - Editar matrícula</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link rel="stylesheet" href="assets/css/main.css">
    <link rel="stylesheet" href="assets/css/estilos.css">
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
						<a href="index.jsp" class="btn-exit-system"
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
                        <i class="zmdi zmdi-menu zmdi-hc-fw"></i>
                    </a>
                </li>
            </ul>
        </nav>


        <!-- CONTENIDO DEL FORMULARIO -->
        <div class="container-fluid">
            <div class="page-header">
                <h1 class="text-titles">
                    <i class="zmdi zmdi-assignment zmdi-hc-fw"></i>
                    Matrículas
                    <small>Editar matrícula</small>
                </h1>
            </div>
        </div>

        <div class="container-fluid">
            <div class="row">
                <div class="col-xs-12">

                    <div class="panel panel-info">
                        <div class="panel-heading">
                            <h3 class="panel-title">
                                <i class="zmdi zmdi-edit"></i>
                                Actualizar información de la matrícula
                            </h3>
                        </div>

                        <div class="panel-body">

                            <c:forEach var="matriculaLists" items="${matriculaLists}">

                                <form action="matricula"
                                      method="POST"
                                      enctype="multipart/form-data"
                                      class="formulario"
                                      id="formulario">

                                    <!-- IDENTIFICADOR DE LA MATRÍCULA -->
                                    <input type="hidden"
                                           name="idMatricula"
                                           value="${matriculaLists.idMatricula}">

                                    <!-- FECHA DE MATRÍCULA -->
                                    <input type="hidden"
                                           name="fechaMatricula"
                                           value="${matriculaLists.fechaMatricula}">

                                    <!-- IDENTIFICADOR DEL ESTUDIANTE -->
                                    <input type="hidden"
                                           name="estu"
                                           value="${matriculaLists.idEstudiante}">


                                    <div class="formulario__grupo">
                                        <label for="nombreEstu">
                                            Nombre del estudiante
                                        </label>

                                        <input type="text"
                                               class="formulario__input"
                                               name="nombreEstu"
                                               id="nombreEstu"
                                               value="${matriculaLists.nombreEstu}"
                                               readonly>
                                    </div>


                                    <div class="formulario__grupo">
                                        <label for="apellidoEstu">
                                            Apellido del estudiante
                                        </label>

                                        <input type="text"
                                               class="formulario__input"
                                               name="apellidoEstu"
                                               id="apellidoEstu"
                                               value="${matriculaLists.apellidoEstu}"
                                               readonly>
                                    </div>


                                    <div class="formulario__grupo">
                                        <label for="Archivo">
                                            Archivo PDF
                                        </label>

                                        <input type="file"
                                               class="formulario__input"
                                               name="Archivo"
                                               id="Archivo"
                                               accept=".pdf,application/pdf">

                                        <small>
                                            Si no seleccionas otro archivo,
                                            se conservará el PDF actual.
                                        </small>
                                    </div>


                                    <div class="formulario__grupo">
                                        <label for="observacionEstudiante">
                                            Observación del acudiente
                                        </label>

                                        <textarea class="formulario__input"
                                                  name="observacionEstudiante"
                                                  id="observacionEstudiante"
                                                  readonly>${matriculaLists.observacionEstu}</textarea>
                                    </div>


                                    <div class="formulario__grupo">
                                        <label for="observacionRectora">
                                            Observación de la rectora
                                        </label>

                                        <textarea class="formulario__input"
                                                  name="observacionRectora"
                                                  id="observacionRectora">${matriculaLists.observacionRectora}</textarea>
                                    </div>


                                    <div class="formulario__grupo">
                                        <label for="anoMatricula">
                                            Año de matrícula
                                        </label>

                                        <input type="number"
                                               class="formulario__input"
                                               name="anoMatricula"
                                               id="anoMatricula"
                                               min="2020"
                                               max="2100"
                                               value="${matriculaLists.anoMatricula}"
                                               required>
                                    </div>

                                <div class="formulario__grupo">
                                    <label for="gradoMatricula">
                                        Grado
                                    </label>

                                    <select class="formulario__input"
                                            name="gradoMatricula"
                                            id="gradoMatricula"
                                            required>

                                        <option value="Jardin"
                                            <c:if test="${matriculaLists.gradoMatricula eq 'Jardin'}">
                                                selected
                                            </c:if>>
                                            Jardin
                                        </option>

                                        <option value="Prejardin"
                                            <c:if test="${matriculaLists.gradoMatricula eq 'Prejardin'}">
                                                selected
                                            </c:if>>
                                            Prejardin
                                        </option>

                                    </select>
                                </div>


                                    <div class="formulario__grupo">
                                        <label for="estadoMatricula">
                                            Estado de la matrícula
                                        </label>

                                        <select class="formulario__input"
                                                name="estadoMatricula"
                                                id="estadoMatricula"
                                                required>

                                            <option value="En revision"
                                                <c:if test="${matriculaLists.estadoMatricula eq 'En revision'}">
                                                    selected
                                                </c:if>>
                                                En revisión
                                            </option>

                                            <option value="Rechazada"
                                                <c:if test="${matriculaLists.estadoMatricula eq 'Rechazada'}">
                                                    selected
                                                </c:if>>
                                                Rechazada
                                            </option>

                                            <option value="Aprobada"
                                                <c:if test="${matriculaLists.estadoMatricula eq 'Aprobada'}">
                                                    selected
                                                </c:if>>
                                                Aprobada
                                            </option>

                                        </select>
                                    </div>


                                    <div class="formulario__grupo formulario__grupo-btn-enviar">

                                        <button type="submit"
                                                class="btn btn-info btn-raised btn-sm"
                                                name="accion"
                                                value="actualizar">

                                            <i class="zmdi zmdi-floppy"></i>
                                            Guardar cambios

                                        </button>

                                        <a href="matricula?accion=consultarMatricula"
                                           class="btn btn-default">
                                            Cancelar
                                        </a>

                                    </div>

                                </form>

                            </c:forEach>

                        </div>
                    </div>

                </div>
            </div>
        </div>

    </section>


    <!-- SCRIPTS -->
    <script src="assets/js/jquery-3.1.1.min.js"></script>
    <script src="assets/js/bootstrap.min.js"></script>
    <script src="assets/js/material.min.js"></script>
    <script src="assets/js/ripples.min.js"></script>
    <script src="assets/js/sweetalert2.min.js"></script>
    <script src="assets/js/main.js"></script>

</body>
</html>

package controller;

import java.io.IOException;
import java.text.Normalizer;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.preguntasFrecuentesDao;
import model.preguntasFrecuentesVo;

public class preguntasFrecuentesController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private preguntasFrecuentesDao dao = new preguntasFrecuentesDao();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        procesarSolicitud(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        procesarSolicitud(request, response);
    }

    // =====================================================
    // PROCESAR SOLICITUD
    // =====================================================

    private void procesarSolicitud(HttpServletRequest request,
                                   HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String accion = request.getParameter("accion");

        if ("consultarChat".equals(accion)) {
            consultarChat(request, response);
            return;
        }

        if (!esAdministrador(request)) {
            response.sendRedirect("index.jsp");
            return;
        }

        if ("consultar".equals(accion)) {
            consultarPreguntas(request, response);

        } else if ("nuevo".equals(accion)) {
            request.getRequestDispatcher(
                    "/views/Chatbot/RegistrarPreguntaFrecuente.jsp"
            ).forward(request, response);

        } else if ("registrar".equals(accion)) {
            registrarPregunta(request, response);

        } else if ("editar".equals(accion)) {
            consultarParaEditar(request, response);

        } else if ("actualizar".equals(accion)) {
            actualizarPregunta(request, response);

        } else if ("desactivar".equals(accion)) {
            desactivarPregunta(request, response);

        } else {
            response.sendRedirect(
                    "preguntasFrecuentes?accion=consultar"
            );
        }
    }

    // =====================================================
    // VALIDAR ADMINISTRADOR
    // =====================================================

    private boolean esAdministrador(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null) {
            System.out.println("FAQ: No existe una sesión activa");
            return false;
        }

        Object username = session.getAttribute("username");
        Object nivel = session.getAttribute("nivel");

        System.out.println("========== VALIDACIÓN FAQ ==========");
        System.out.println("Usuario: " + username);
        System.out.println("Nivel: " + nivel);
        System.out.println("====================================");

        return username != null
                && nivel != null
                && "1".equals(String.valueOf(nivel).trim());
    }

    // =====================================================
    // CONSULTAR TODAS LAS PREGUNTAS
    // =====================================================

    private void consultarPreguntas(HttpServletRequest request,
                                    HttpServletResponse response)
            throws ServletException, IOException {

        List<preguntasFrecuentesVo> preguntas = dao.listarTodas();

        request.setAttribute("preguntas", preguntas);

        request.getRequestDispatcher(
                "/views/Chatbot/PreguntasFrecuentes.jsp"
        ).forward(request, response);
    }

    // =====================================================
    // REGISTRAR PREGUNTA
    // =====================================================

    private void registrarPregunta(HttpServletRequest request,
                                   HttpServletResponse response)
            throws IOException {

        String preguntaTexto = request.getParameter("pregunta");
        String respuesta = request.getParameter("respuesta");
        String categoria = request.getParameter("categoria");
        String palabrasClave = request.getParameter("palabrasClave");

        if (estaVacio(preguntaTexto) || estaVacio(respuesta)) {
            response.sendRedirect(
                    "preguntasFrecuentes?accion=nuevo&error=campos"
            );
            return;
        }

        preguntasFrecuentesVo pregunta =
                new preguntasFrecuentesVo();

        pregunta.setPregunta(preguntaTexto.trim());
        pregunta.setRespuesta(respuesta.trim());
        pregunta.setCategoria(
                categoria == null ? "" : categoria.trim()
        );
        pregunta.setPalabrasClave(
                palabrasClave == null ? "" : palabrasClave.trim()
        );
        pregunta.setEstado(1);

        boolean registrado = dao.registrar(pregunta);

        if (registrado) {
            response.sendRedirect(
                    "preguntasFrecuentes?accion=consultar&mensaje=registrado"
            );
        } else {
            response.sendRedirect(
                    "preguntasFrecuentes?accion=nuevo&error=registro"
            );
        }
    }

    // =====================================================
    // CONSULTAR UNA PREGUNTA PARA EDITAR
    // =====================================================

    private void consultarParaEditar(HttpServletRequest request,
                                     HttpServletResponse response)
            throws ServletException, IOException {

        int idPregunta = obtenerId(request);

        if (idPregunta <= 0) {
            response.sendRedirect(
                    "preguntasFrecuentes?accion=consultar"
            );
            return;
        }

        preguntasFrecuentesVo pregunta = dao.consultar(idPregunta);

        if (pregunta == null) {
            response.sendRedirect(
                    "preguntasFrecuentes?accion=consultar&error=noEncontrada"
            );
            return;
        }

        request.setAttribute("pregunta", pregunta);

        request.getRequestDispatcher(
                "/views/Chatbot/EditarPreguntaFrecuente.jsp"
        ).forward(request, response);
    }

    // =====================================================
    // ACTUALIZAR PREGUNTA
    // =====================================================

    private void actualizarPregunta(HttpServletRequest request,
                                    HttpServletResponse response)
            throws IOException {

        int idPregunta = obtenerId(request);

        String preguntaTexto = request.getParameter("pregunta");
        String respuesta = request.getParameter("respuesta");
        String categoria = request.getParameter("categoria");
        String palabrasClave = request.getParameter("palabrasClave");
        String estadoTexto = request.getParameter("estado");

        if (idPregunta <= 0
                || estaVacio(preguntaTexto)
                || estaVacio(respuesta)) {

            response.sendRedirect(
                    "preguntasFrecuentes?accion=consultar&error=campos"
            );
            return;
        }

        preguntasFrecuentesVo pregunta =
                new preguntasFrecuentesVo();

        pregunta.setIdPregunta(idPregunta);
        pregunta.setPregunta(preguntaTexto.trim());
        pregunta.setRespuesta(respuesta.trim());
        pregunta.setCategoria(
                categoria == null ? "" : categoria.trim()
        );
        pregunta.setPalabrasClave(
                palabrasClave == null ? "" : palabrasClave.trim()
        );

        int estado = "0".equals(estadoTexto) ? 0 : 1;
        pregunta.setEstado(estado);

        boolean actualizado = dao.actualizar(pregunta);

        if (actualizado) {
            response.sendRedirect(
                    "preguntasFrecuentes?accion=consultar&mensaje=actualizado"
            );
        } else {
            response.sendRedirect(
                    "preguntasFrecuentes?accion=editar&idPregunta="
                    + idPregunta + "&error=actualizar"
            );
        }
    }

    // =====================================================
    // DESACTIVAR PREGUNTA
    // =====================================================

    private void desactivarPregunta(HttpServletRequest request,
                                    HttpServletResponse response)
            throws IOException {

        int idPregunta = obtenerId(request);

        if (idPregunta <= 0) {
            response.sendRedirect(
                    "preguntasFrecuentes?accion=consultar"
            );
            return;
        }

        boolean desactivado = dao.desactivar(idPregunta);

        if (desactivado) {
            response.sendRedirect(
                    "preguntasFrecuentes?accion=consultar&mensaje=desactivado"
            );
        } else {
            response.sendRedirect(
                    "preguntasFrecuentes?accion=consultar&error=desactivar"
            );
        }
    }

    // =====================================================
    // OBTENER ID
    // =====================================================

    private int obtenerId(HttpServletRequest request) {

        try {
            return Integer.parseInt(
                    request.getParameter("idPregunta")
            );
        } catch (Exception e) {
            return 0;
        }
    }

    // =====================================================
    // VALIDAR CAMPOS VACÍOS
    // =====================================================

    private boolean estaVacio(String texto) {
        return texto == null || texto.trim().isEmpty();
    }

    // =====================================================
    // CHATBOT: CONSULTAR PREGUNTA
    // =====================================================

    private void consultarChat(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException {

        String consulta = request.getParameter("pregunta");

        if (estaVacio(consulta)) {
            responderPregunta(response,
                    "Por favor, escribe una pregunta para poder ayudarte.");
            return;
        }

        // Consultar todas las preguntas y las activas
        List<preguntasFrecuentesVo> todasLasPreguntas =
                dao.listarTodasParaChat();

        List<preguntasFrecuentesVo> preguntas =
                dao.listarActivas();

        if (todasLasPreguntas == null || todasLasPreguntas.isEmpty()) {
            responderPregunta(response,
                    "En este momento no tengo preguntas frecuentes disponibles.");
            return;
        }

        Set<String> palabrasConsulta = obtenerPalabras(consulta);

        // =================================================
        // 1. REVISAR COINCIDENCIAS CON PREGUNTAS INACTIVAS
        // =================================================

        double mejorPuntajeInactivo = 0.0;
        double mejorPuntajeActivo = 0.0;

        for (preguntasFrecuentesVo pregunta : todasLasPreguntas) {

            String textoReferencia =
                    pregunta.getPregunta() + " "
                    + (pregunta.getPalabrasClave() == null
                    ? ""
                    : pregunta.getPalabrasClave());

            Set<String> palabrasReferencia =
                    obtenerPalabras(textoReferencia);

            double puntaje = calcularCoincidencia(
                    palabrasConsulta,
                    palabrasReferencia
            );

            if (pregunta.getEstado() == 0
                    && puntaje > mejorPuntajeInactivo) {

                mejorPuntajeInactivo = puntaje;
            }

            if (pregunta.getEstado() == 1
                    && puntaje > mejorPuntajeActivo) {

                mejorPuntajeActivo = puntaje;
            }
        }

        if (mejorPuntajeInactivo >= 0.35
                && mejorPuntajeInactivo
                > mejorPuntajeActivo + 0.08) {

            responderPregunta(response,
                    "Lo sentimos, actualmente no tenemos información "
                    + "disponible sobre ese tema. "
                    + "Te invitamos a comunicarte con Canguritos "
                    + "Kindergarten para recibir más información.");

            return;
        }

        if (preguntas == null || preguntas.isEmpty()) {
            responderPregunta(response,
                    "En este momento no tengo información disponible. "
                    + "Te invitamos a comunicarte con la institución.");
            return;
        }

        preguntasFrecuentesVo encontrada = null;

        // =================================================
        // 2. MATRÍCULA PRESENCIAL - ID 18
        // =================================================

        boolean mencionaPresencial =
                palabrasConsulta.contains("presencial")
                || palabrasConsulta.contains("personalmente")
                || palabrasConsulta.contains("fisicamente");

        if (mencionaPresencial) {

            encontrada = buscarPorId(preguntas, 18);

            if (encontrada != null) {
                responderPregunta(response, encontrada.getRespuesta());
                return;
            }
        }

        // =================================================
        // 3. DOCUMENTOS OLVIDADOS - ID 20
        // =================================================

        boolean mencionaOlvido =
                palabrasConsulta.contains("olvide")
                || palabrasConsulta.contains("olvidar")
                || palabrasConsulta.contains("olvidado")
                || palabrasConsulta.contains("olvidada")
                || palabrasConsulta.contains("olvido");

        boolean mencionaAdjuntar =
                palabrasConsulta.contains("adjuntar")
                || palabrasConsulta.contains("adjunte")
                || palabrasConsulta.contains("adjunto")
                || palabrasConsulta.contains("archivo")
                || palabrasConsulta.contains("cargar")
                || palabrasConsulta.contains("subir")
                || palabrasConsulta.contains("reemplazar");

        boolean mencionaDocumento =
                palabrasConsulta.contains("documento")
                || palabrasConsulta.contains("documentos");

        if (mencionaOlvido && (mencionaAdjuntar || mencionaDocumento)) {

            encontrada = buscarPorId(preguntas, 20);

            if (encontrada != null) {
                responderPregunta(response, encontrada.getRespuesta());
                return;
            }
        }

        // =================================================
        // 4. DOCUMENTOS INCOMPLETOS - ID 17
        // =================================================

        boolean mencionaFaltantes =
                palabrasConsulta.contains("faltan")
                || palabrasConsulta.contains("falta")
                || palabrasConsulta.contains("incompletos")
                || palabrasConsulta.contains("incompleto")
                || palabrasConsulta.contains("incompleta")
                || palabrasConsulta.contains("incompletas")
                || palabrasConsulta.contains("entregar")
                || palabrasConsulta.contains("entrego")
                || palabrasConsulta.contains("faltantes");

        if (mencionaDocumento && mencionaFaltantes) {

            encontrada = buscarPorId(preguntas, 17);

            if (encontrada != null) {
                responderPregunta(response, encontrada.getRespuesta());
                return;
            }
        }

        // =================================================
        // 5. DESPUÉS DE ENVIAR DOCUMENTOS - ID 8
        // =================================================

        boolean mencionaDespues =
                palabrasConsulta.contains("despues")
                || palabrasConsulta.contains("luego");

        boolean mencionaEnvio =
                palabrasConsulta.contains("enviar")
                || palabrasConsulta.contains("envie")
                || palabrasConsulta.contains("envio")
                || palabrasConsulta.contains("enviados")
                || palabrasConsulta.contains("enviadas");

        if (mencionaDocumento && mencionaDespues && mencionaEnvio) {

            encontrada = buscarPorId(preguntas, 8);

            if (encontrada != null) {
                responderPregunta(response, encontrada.getRespuesta());
                return;
            }
        }

        // =================================================
        // 6. DOCUMENTOS GENERALES - ID 2
        // =================================================

        boolean consultaDocumentos =
                palabrasConsulta.contains("documento")
                || palabrasConsulta.contains("documentos")
                || palabrasConsulta.contains("papeles")
                || palabrasConsulta.contains("documentacion");

        if (consultaDocumentos) {

            encontrada = buscarPorId(preguntas, 2);

            if (encontrada != null) {
                responderPregunta(response, encontrada.getRespuesta());
                return;
            }
        }

        // =================================================
        // 7. COSTO DE MATRÍCULA - ID 21
        // =================================================

        boolean consultaCosto =
                palabrasConsulta.contains("costo")
                || palabrasConsulta.contains("costos")
                || palabrasConsulta.contains("cuesta")
                || palabrasConsulta.contains("precio")
                || palabrasConsulta.contains("precios")
                || palabrasConsulta.contains("valor")
                || palabrasConsulta.contains("dinero")
                || palabrasConsulta.contains("gratis")
                || palabrasConsulta.contains("gratuita")
                || palabrasConsulta.contains("gratuito")
                || palabrasConsulta.contains("pago")
                || palabrasConsulta.contains("pagos");

        if (consultaCosto) {

            encontrada = buscarPorId(preguntas, 21);

            if (encontrada != null) {
                responderPregunta(response, encontrada.getRespuesta());
                return;
            }
        }

        // =================================================
        // 8. FECHA DE INICIO DE MATRÍCULAS
        // =================================================

        boolean consultaFecha =
                palabrasConsulta.contains("cuando")
                || palabrasConsulta.contains("fecha")
                || palabrasConsulta.contains("fechas")
                || palabrasConsulta.contains("empiezan")
                || palabrasConsulta.contains("comienzan")
                || palabrasConsulta.contains("inicio");

        boolean mencionaMatricula =
                palabrasConsulta.contains("matricula")
                || palabrasConsulta.contains("matriculas")
                || palabrasConsulta.contains("inscripcion")
                || palabrasConsulta.contains("inscripciones");

        if (consultaFecha && mencionaMatricula) {

            encontrada = buscarPorTexto(preguntas, "comienzan");

            if (encontrada != null) {
                responderPregunta(response, encontrada.getRespuesta());
                return;
            }
        }

        // =================================================
        // 9. BÚSQUEDA GENERAL SOLO EN PREGUNTAS ACTIVAS
        // =================================================

        double mejorPuntajeGeneral = 0.0;

        encontrada = null;

        for (preguntasFrecuentesVo pregunta : preguntas) {

            String textoReferencia =
                    pregunta.getPregunta() + " "
                    + (pregunta.getPalabrasClave() == null
                    ? ""
                    : pregunta.getPalabrasClave());

            Set<String> palabrasReferencia =
                    obtenerPalabras(textoReferencia);

            double puntaje = calcularCoincidencia(
                    palabrasConsulta,
                    palabrasReferencia
            );

            if (puntaje > mejorPuntajeGeneral) {
                mejorPuntajeGeneral = puntaje;
                encontrada = pregunta;
            }
        }

        if (encontrada != null && mejorPuntajeGeneral >= 0.20) {

            responderPregunta(response, encontrada.getRespuesta());

        } else {

            responderPregunta(response,
                    "¡Gracias por tu pregunta! No encontré una respuesta "
                    + "exacta en mis preguntas frecuentes. "
                    + "Puedes comunicarte con la institución para recibir "
                    + "más información sobre el proceso de matrícula.");
        }
    }

    // =====================================================
    // BUSCAR PREGUNTA POR ID
    // =====================================================

    private preguntasFrecuentesVo buscarPorId(
            List<preguntasFrecuentesVo> preguntas, int id) {

        for (preguntasFrecuentesVo pregunta : preguntas) {

            if (pregunta.getIdPregunta() == id) {
                return pregunta;
            }
        }

        return null;
    }

    // =====================================================
    // BUSCAR PREGUNTA POR TEXTO
    // =====================================================

    private preguntasFrecuentesVo buscarPorTexto(
            List<preguntasFrecuentesVo> preguntas, String palabra) {

        for (preguntasFrecuentesVo pregunta : preguntas) {

            String texto = normalizar(pregunta.getPregunta());

            if (texto.contains(normalizar(palabra))) {
                return pregunta;
            }
        }

        return null;
    }

    // =====================================================
    // NORMALIZAR TEXTO Y OBTENER PALABRAS
    // =====================================================

    private Set<String> obtenerPalabras(String texto) {

        Set<String> palabras = new HashSet<String>();

        if (texto == null) {
            return palabras;
        }

        String normalizado = normalizar(texto);

        String[] tokens = normalizado.split("\\s+");

        Set<String> palabrasIgnoradas = new HashSet<String>(
                Arrays.asList(
                        "que", "como", "cual", "cuales",
                        "donde", "cuando", "para", "por",
                        "con", "una", "uno", "los", "las",
                        "del", "al", "mi", "mis", "su",
                        "sus", "el", "la", "de", "en",
                        "y", "o", "a", "es", "si",
                        "me", "se", "puedo", "puede",
                        "hacer", "hago", "hay", "un",
                        "no", "todos", "todo", "tiene"
                )
        );

        for (String palabra : tokens) {

            if (palabra.length() > 1
                    && !palabrasIgnoradas.contains(palabra)) {

                palabras.add(palabra);
            }
        }

        return palabras;
    }

    // =====================================================
    // QUITAR TILDES Y SIGNOS
    // =====================================================

    private String normalizar(String texto) {

        if (texto == null) {
            return "";
        }

        String resultado = texto.toLowerCase();

        resultado = Normalizer.normalize(
                resultado,
                Normalizer.Form.NFD
        );

        resultado = resultado.replaceAll("\\p{M}", "");
        resultado = resultado.replaceAll("[^a-z0-9\\s]", " ");
        resultado = resultado.replaceAll("\\s+", " ").trim();

        return resultado;
    }

    // =====================================================
    // CALCULAR COINCIDENCIA
    // =====================================================

    private double calcularCoincidencia(
            Set<String> consulta,
            Set<String> referencia) {

        if (consulta.isEmpty() || referencia.isEmpty()) {
            return 0.0;
        }

        int coincidencias = 0;

        for (String palabra : consulta) {

            if (referencia.contains(palabra)) {
                coincidencias++;
            }
        }

        double porcentajeConsulta =
                (double) coincidencias / consulta.size();

        double porcentajeReferencia =
                (double) coincidencias / referencia.size();

        return (0.7 * porcentajeConsulta)
                + (0.3 * porcentajeReferencia);
    }

    // =====================================================
    // RESPONDER AL CHATBOT
    // =====================================================

    private void responderPregunta(
            HttpServletResponse response,
            String respuesta) throws IOException {

        String json = "{\"respuesta\":\""
                + escaparJSON(respuesta)
                + "\"}";

        enviarJSON(response, json);
    }

    // =====================================================
    // ESCAPAR CARACTERES PARA JSON
    // =====================================================

    private String escaparJSON(String texto) {

        if (texto == null) {
            return "";
        }

        return texto
                .replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                .replace("\t", "\\t");
    }

    // =====================================================
    // ENVIAR RESPUESTA JSON
    // =====================================================

    private void enviarJSON(
            HttpServletResponse response,
            String json) throws IOException {

        response.setContentType("application/json;charset=UTF-8");
        response.getWriter().write(json);
    }
}


package controller;

import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.Part;

import java.io.IOException;
import java.io.InputStream;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.estudianteDao;
import model.estudianteVo;
import model.matriculaDao;
import model.matriculaVo;

@MultipartConfig
public class matriculaController extends HttpServlet {

    matriculaVo r = new matriculaVo();
    matriculaDao rd = new matriculaDao();

    // =========================================
    // EVITAR QUE EL NAVEGADOR GUARDE PAGINAS PRIVADAS
    // =========================================

    private void evitarCache(HttpServletResponse resp) {
        resp.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        resp.setHeader("Pragma", "no-cache");
        resp.setDateHeader("Expires", 0);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        evitarCache(resp);

        System.out.println("Entró al DoGet");

        String accion = req.getParameter("accion");

        if (accion == null || accion.trim().isEmpty()) {
            accion = "consultarMatricula";
        }

        switch (accion) {

            case "index":
                req.getRequestDispatcher("index.jsp").forward(req, resp);
                break;

            case "añadirMatricula":
                formulario(req, resp);
                break;

            case "consultarMatricula":
                listar(req, resp);
                break;

            case "consultarMatriculaEst":
                listarMatricula(req, resp);
                break;

            case "editarMatricula":
                actualizar(req, resp);
                break;

            case "editarMatriculaEts":
                actualizarMatricula(req, resp);
                break;

            case "eliminarMatricula":
                eliminar(req, resp);
                break;

            case "dashboardAdmin":
                dashboardAdmin(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        evitarCache(resp);

        System.out.println("Entró al DoPost");

        String accion = req.getParameter("accion");

        System.out.println("Acción recibida en DoPost: " + accion);

        if (accion == null || accion.trim().isEmpty()) {
            resp.sendRedirect("matricula?accion=consultarMatriculaEst");
            return;
        }

        switch (accion) {

            case "add":
                System.out.println("Entró al método ADD");
                add(req, resp);
                break;

            case "actualizar":
                edit(req, resp);
                break;

            case "actualizarMatriculaEst":
                editMatricula(req, resp);
                break;
        }
    }

    // =========================================
    // DASHBOARD ADMINISTRATIVO
    // =========================================

    private void dashboardAdmin(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession sesion = req.getSession(false);

        // Verificar que exista una sesión de administrador
        if (sesion == null || sesion.getAttribute("username") == null
                || !"1".equals(String.valueOf(sesion.getAttribute("nivel")))) {

            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        try {

            int total = rd.contarTotal();

            int enRevision = rd.contarPorEstado("En revision");

            int aprobadas = rd.contarPorEstado("Aprobada");

            int rechazadas = rd.contarPorEstado("Rechazada");

            List<matriculaVo> ultimas = rd.listarUltimasSolicitudes();

            req.setAttribute("total", total);
            req.setAttribute("enRevision", enRevision);
            req.setAttribute("aprobadas", aprobadas);
            req.setAttribute("rechazadas", rechazadas);
            req.setAttribute("ultimas", ultimas);

            req.getRequestDispatcher("dashboard.jsp").forward(req, resp);

        } catch (Exception e) {

            System.out.println("Error al cargar el dashboard: " + e.getMessage());

            e.printStackTrace();

            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "No fue posible cargar el dashboard.");
        }
    }

    // =========================================
    // ABRIR FORMULARIO DE MATRÍCULA
    // =========================================

    private void formulario(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession sesion = req.getSession(false);

        if (sesion == null || sesion.getAttribute("username") == null
                || !"2".equals(String.valueOf(sesion.getAttribute("nivel")))) {

            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        try {

            String correo = String.valueOf(sesion.getAttribute("username"));

            estudianteDao estudianteDao = new estudianteDao();

            List<estudianteVo> estudiantes =
                    estudianteDao.listarEstPorCorreoAcudiente(correo);

            req.setAttribute("estudiantes", estudiantes);

            req.getRequestDispatcher("views/Matricula/addMatricula.jsp")
                    .forward(req, resp);

        } catch (Exception e) {

            e.printStackTrace();

            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "No fue posible cargar los estudiantes del acudiente.");
        }
    }

    // =========================================
    // OBTENER ARCHIVO PDF
    // =========================================

    private byte[] obtenerArchivo(HttpServletRequest req)
            throws IOException, ServletException {

        Part archivo = req.getPart("Archivo");

        if (archivo == null || archivo.getSize() == 0) {
            return null;
        }

        String nombreArchivo = archivo.getSubmittedFileName();

        if (nombreArchivo == null ||
                !nombreArchivo.toLowerCase().endsWith(".pdf")) {

            throw new ServletException("El archivo debe tener formato PDF.");
        }

        try (InputStream entrada = archivo.getInputStream()) {
            return entrada.readAllBytes();
        }
    }

    // =========================================
    // AGREGAR MATRÍCULA VISTA ESTUDIANTE
    // =========================================

    private void add(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession sesion = req.getSession(false);

        if (sesion == null || sesion.getAttribute("username") == null
                || !"2".equals(String.valueOf(sesion.getAttribute("nivel")))) {

            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        try {

            String correo = String.valueOf(sesion.getAttribute("username"));

            estudianteDao estudianteDao = new estudianteDao();

            List<estudianteVo> estudiantes =
                    estudianteDao.listarEstPorCorreoAcudiente(correo);

            int idEstudiante = Integer.parseInt(req.getParameter("estu"));

            estudianteVo seleccionado = null;

            for (estudianteVo estudiante : estudiantes) {

                if (estudiante.getIdEstudiante() == idEstudiante) {
                    seleccionado = estudiante;
                    break;
                }
            }

            if (seleccionado == null) {

                throw new ServletException(
                        "El estudiante seleccionado no pertenece al acudiente.");
            }

            r.setNombreEstu(seleccionado.getNombreEstudiante());
            r.setApellidoEstu(seleccionado.getApellidoEstudiante());
            r.setIdEstudiante(seleccionado.getIdEstudiante());

            byte[] archivoPDF = obtenerArchivo(req);

            if (archivoPDF == null) {

                req.setAttribute("error", "Debes seleccionar un archivo PDF.");
                req.setAttribute("estudiantes", estudiantes);

                req.getRequestDispatcher("views/Matricula/addMatricula.jsp")
                        .forward(req, resp);

                return;
            }

            r.setArchivo(archivoPDF);

            r.setObservacionEstu(req.getParameter("observacionEstudiante"));
            r.setObservacionRectora(req.getParameter("observacionRectora"));
            r.setEstadoMatricula("En revision");
            r.setAnoMatricula(Integer.parseInt(req.getParameter("anoMatricula")));
            r.setGradoMatricula(req.getParameter("gradoMatricula"));

            int filas = rd.add(r);

            if (filas > 0) {
                System.out.println("¡Matrícula insertada correctamente!");
            } else {
                System.out.println("No se insertó ningún registro.");
            }

            listarMatricula(req, resp);

        } catch (Exception e) {

            System.out.println("Error al insertar matrícula:");
            e.printStackTrace();

            req.setAttribute("error",
                    "No fue posible registrar la matrícula. Verifica los datos.");

            try {

                String correo = String.valueOf(sesion.getAttribute("username"));

                estudianteDao estudianteDao = new estudianteDao();

                req.setAttribute("estudiantes",
                        estudianteDao.listarEstPorCorreoAcudiente(correo));

                req.getRequestDispatcher("views/Matricula/addMatricula.jsp")
                        .forward(req, resp);

            } catch (Exception ex) {

                ex.printStackTrace();

                resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            }
        }
    }

    // =========================================
    // LISTAR MATRÍCULA VISTA ESTUDIANTE
    // =========================================

    private void listarMatricula(HttpServletRequest req,
            HttpServletResponse resp) {

        try {

            List<matriculaVo> matriculaList = rd.listar();

            req.setAttribute("listar", matriculaList);

            req.getRequestDispatcher(
                    "views/Matricula/listMatriculacopy.jsp")
                    .forward(req, resp);

            System.out.println("Datos listados para la edición");

        } catch (Exception e) {

            System.out.println("Hay problemas al listar los datos: "
                    + e.getMessage());

            e.printStackTrace();
        }
    }

    // =========================================
    // LISTAR MATRÍCULA VISTA RECTORA
    // =========================================

    private void listar(HttpServletRequest req, HttpServletResponse resp) {

        try {

            List<matriculaVo> matriculaList = rd.listar();

            req.setAttribute("listar", matriculaList);

            req.getRequestDispatcher(
                    "views/Matricula/listMatricula.jsp")
                    .forward(req, resp);

            System.out.println("Datos listados para la edición");

        } catch (Exception e) {

            System.out.println("Hay problemas al listar los datos: "
                    + e.getMessage());

            e.printStackTrace();
        }
    }

    // =========================================
    // ABRIR EDICIÓN DE MATRÍCULA VISTA RECTORA
    // =========================================

    private void actualizar(HttpServletRequest req,
            HttpServletResponse resp) {

        if (req.getParameter("idMatricula") != null) {

            r.setIdMatricula(
                    Integer.parseInt(req.getParameter("idMatricula")));
        }

        try {

            List<matriculaVo> matriculaLists =
                    rd.listarMatriculas(r.getIdMatricula());

            req.setAttribute("matriculaLists", matriculaLists);

            req.getRequestDispatcher(
                    "views/Matricula/editMatricula.jsp")
                    .forward(req, resp);

            System.out.println(
                    "Datos listados exitosamente en la edición");

        } catch (Exception e) {

            System.out.println("Ocurrieron problemas al listar los datos: "
                    + e.getMessage());

            e.printStackTrace();
        }
    }

    // =========================================
    // EDITAR MATRÍCULA VISTA RECTORA
    // =========================================

    private void edit(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            r.setIdMatricula(
                    Integer.parseInt(req.getParameter("idMatricula")));

            r.setFechaMatricula(req.getParameter("fechaMatricula"));
            r.setNombreEstu(req.getParameter("nombreEstu"));
            r.setApellidoEstu(req.getParameter("apellidoEstu"));

            // Conservar el PDF anterior si no se selecciona uno nuevo
            byte[] archivoPDF = obtenerArchivo(req);

            if (archivoPDF != null) {

                r.setArchivo(archivoPDF);

            } else {

                List<matriculaVo> anterior =
                        rd.listarMatriculas(r.getIdMatricula());

                if (!anterior.isEmpty()) {
                    r.setArchivo(anterior.get(0).getArchivo());
                }
            }

            r.setObservacionEstu(
                    req.getParameter("observacionEstudiante"));

            r.setObservacionRectora(
                    req.getParameter("observacionRectora"));

            r.setEstadoMatricula(
                    req.getParameter("estadoMatricula"));

            r.setAnoMatricula(
                    Integer.parseInt(req.getParameter("anoMatricula")));

            r.setGradoMatricula(
                    req.getParameter("gradoMatricula"));

            r.setIdEstudiante(
                    Integer.parseInt(req.getParameter("estu")));

            rd.actualizar(r);

            System.out.println("Matrícula actualizada correctamente");

            listar(req, resp);

        } catch (Exception e) {

            System.out.println("Ocurrió un error al editar:");
            e.printStackTrace();
        }
    }

    // =========================================
    // ABRIR EDICIÓN DE MATRÍCULA VISTA ESTUDIANTE
    // =========================================

    private void actualizarMatricula(HttpServletRequest req,
            HttpServletResponse resp) {

        if (req.getParameter("idMatricula") != null) {

            r.setIdMatricula(
                    Integer.parseInt(req.getParameter("idMatricula")));
        }

        try {

            List<matriculaVo> matriculaLists =
                    rd.listarMatricula(r.getIdMatricula());

            req.setAttribute("matriculaLists", matriculaLists);

            req.getRequestDispatcher(
                    "views/Matricula/editMatriculacopy.jsp")
                    .forward(req, resp);

            System.out.println(
                    "Datos listados exitosamente en la edición");

        } catch (Exception e) {

            System.out.println("Ocurrieron problemas al listar los datos: "
                    + e.getMessage());

            e.printStackTrace();
        }
    }

    // =========================================
    // EDITAR MATRÍCULA VISTA ESTUDIANTE
    // =========================================

    private void editMatricula(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            r.setIdMatricula(
                    Integer.parseInt(req.getParameter("idMatricula")));

            r.setFechaMatricula(req.getParameter("fechaMatricula"));
            r.setNombreEstu(req.getParameter("nombreEstu"));
            r.setApellidoEstu(req.getParameter("apellidoEstu"));

            // Conservar el PDF anterior si no se selecciona uno nuevo
            byte[] archivoPDF = obtenerArchivo(req);

            if (archivoPDF != null) {

                r.setArchivo(archivoPDF);

            } else {

                List<matriculaVo> anterior =
                        rd.listarMatricula(r.getIdMatricula());

                if (!anterior.isEmpty()) {
                    r.setArchivo(anterior.get(0).getArchivo());
                }
            }

            r.setObservacionEstu(
                    req.getParameter("observacionEstudiante"));

            r.setObservacionRectora(
                    req.getParameter("observacionRectora"));

            r.setEstadoMatricula(
                    req.getParameter("estadoMatricula"));

            r.setAnoMatricula(
                    Integer.parseInt(req.getParameter("anoMatricula")));

            r.setGradoMatricula(
                    req.getParameter("gradoMatricula"));

            r.setIdEstudiante(
                    Integer.parseInt(req.getParameter("estu")));

            rd.actualizar(r);

            System.out.println("Matrícula actualizada correctamente");

            listarMatricula(req, resp);

        } catch (Exception e) {

            System.out.println("Ocurrió un error al editar:");
            e.printStackTrace();
        }
    }

    // =========================================
    // ELIMINAR MATRÍCULA
    // =========================================

    private void eliminar(HttpServletRequest req, HttpServletResponse resp) {

        if (req.getParameter("idMatricula") != null) {

            r.setIdMatricula(
                    Integer.parseInt(req.getParameter("idMatricula")));
        }

        try {

            rd.eliminar(r.getIdMatricula());

            System.out.println("Matrícula eliminada exitosamente");

            listar(req, resp);

        } catch (Exception e) {

            System.out.println("Ocurrió un error al eliminar:");
            e.printStackTrace();
        }
    }
}

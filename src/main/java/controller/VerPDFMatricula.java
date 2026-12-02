
package controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.matriculaDao;

@WebServlet("/verPDFMatricula")
public class VerPDFMatricula extends HttpServlet {

    private matriculaDao dao = new matriculaDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String id = req.getParameter("idMatricula");

        if (id == null || id.trim().isEmpty()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "No se recibió el identificador de la matrícula.");
            return;
        }

        try {
            int idMatricula = Integer.parseInt(id);

            byte[] archivo = dao.obtenerPDF(idMatricula);

            if (archivo == null || archivo.length == 0) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND,
                        "No se encontró el documento PDF.");
                return;
            }

            resp.setContentType("application/pdf");
            resp.setHeader(
                    "Content-Disposition",
                    "inline; filename=\"documento-matricula-" + idMatricula + ".pdf\""
            );

            resp.setContentLength(archivo.length);

            resp.getOutputStream().write(archivo);
            resp.getOutputStream().flush();

        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "El identificador de matrícula no es válido.");

        } catch (SQLException e) {
            throw new ServletException("Error al consultar el PDF.", e);
        }
    }
}
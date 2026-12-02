
package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class matriculaDao {

    Connection con;
    PreparedStatement ps;
    ResultSet rs;
    String sql = null;
    int filas;

    // AGREGAR
    public int add(matriculaVo matricula) throws SQLException {

        sql = "INSERT INTO matricula " +
              "(Nombre_Estudiante, Apellido_Estudiante, Archivo_pdf, " +
              "Observacion_Estudiante, Observacion_Rectora, estadoMatricula, " +
              "anoMatricula, gradoMatricula, idEstudiante) " +
              "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, matricula.getNombreEstu());
            ps.setString(2, matricula.getApellidoEstu());
            ps.setBytes(3, matricula.getArchivo());
            ps.setString(4, matricula.getObservacionEstu());
            ps.setString(5, matricula.getObservacionRectora());
            ps.setString(6, matricula.getEstadoMatricula());
            ps.setInt(7, matricula.getAnoMatricula());
            ps.setString(8, matricula.getGradoMatricula());
            ps.setInt(9, matricula.getIdEstudiante());

            int filas = ps.executeUpdate();

            System.out.println("Filas insertadas: " + filas);

            return filas;

        } catch (SQLException e) {
            System.out.println("Error al registrar matrícula: " + e.getMessage());
            throw e;
        }
    }

    // LISTAR
    public List<matriculaVo> listar() throws SQLException {

        List<matriculaVo> matricula = new ArrayList<>();

        sql = "SELECT * FROM matricula";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                matriculaVo fila = new matriculaVo();

                fila.setIdMatricula(rs.getInt("idMatricula"));
                fila.setFechaMatricula(rs.getString("fechaMatricula"));
                fila.setNombreEstu(rs.getString("Nombre_Estudiante"));
                fila.setApellidoEstu(rs.getString("Apellido_Estudiante"));
                fila.setArchivo(rs.getBytes("Archivo_pdf"));
                fila.setObservacionEstu(rs.getString("Observacion_Estudiante"));
                fila.setObservacionRectora(rs.getString("Observacion_Rectora"));
                fila.setEstadoMatricula(rs.getString("estadoMatricula"));
                fila.setAnoMatricula(rs.getInt("anoMatricula"));
                fila.setGradoMatricula(rs.getString("gradoMatricula"));
                fila.setIdEstudiante(rs.getInt("idEstudiante"));

                matricula.add(fila);
            }

        } catch (SQLException e) {
            System.out.println("Error al listar matrículas: " + e.getMessage());
            throw e;
        }

        return matricula;
    }

    // MODIFICAR Y CONSULTAR
    public List<matriculaVo> listarMatriculas(int idMatricula) throws SQLException {
        return buscarMatriculaPorId(idMatricula);
    }

    public List<matriculaVo> listarMatricula(int idMatricula) throws SQLException {
        return buscarMatriculaPorId(idMatricula);
    }

    // BUSCAR MATRÍCULA POR ID
    private List<matriculaVo> buscarMatriculaPorId(int idMatricula) throws SQLException {

        List<matriculaVo> matriculas = new ArrayList<>();

        sql = "SELECT * FROM matricula WHERE idMatricula = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idMatricula);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    matriculaVo fila = new matriculaVo();

                    fila.setIdMatricula(rs.getInt("idMatricula"));
                    fila.setFechaMatricula(rs.getString("fechaMatricula"));
                    fila.setNombreEstu(rs.getString("Nombre_Estudiante"));
                    fila.setApellidoEstu(rs.getString("Apellido_Estudiante"));
                    fila.setArchivo(rs.getBytes("Archivo_pdf"));
                    fila.setObservacionEstu(rs.getString("Observacion_Estudiante"));
                    fila.setObservacionRectora(rs.getString("Observacion_Rectora"));
                    fila.setEstadoMatricula(rs.getString("estadoMatricula"));
                    fila.setAnoMatricula(rs.getInt("anoMatricula"));
                    fila.setGradoMatricula(rs.getString("gradoMatricula"));
                    fila.setIdEstudiante(rs.getInt("idEstudiante"));

                    matriculas.add(fila);
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al consultar matrícula: " + e.getMessage());
            throw e;
        }

        return matriculas;
    }

    // OBTENER PDF DE UNA MATRÍCULA
    public byte[] obtenerPDF(int idMatricula) throws SQLException {

        String consulta = "SELECT Archivo_pdf FROM matricula WHERE idMatricula = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(consulta)) {

            ps.setInt(1, idMatricula);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getBytes("Archivo_pdf");
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al obtener el PDF: " + e.getMessage());
            throw e;
        }

        return null;
    }

    // ACTUALIZAR
    public int actualizar(matriculaVo matricula) throws SQLException {

        sql = "UPDATE matricula SET Nombre_Estudiante=?, " +
              "Apellido_Estudiante=?, Archivo_pdf=?, " +
              "Observacion_Estudiante=?, Observacion_Rectora=?, " +
              "estadoMatricula=?, anoMatricula=?, gradoMatricula=?, " +
              "idEstudiante=? WHERE idMatricula=?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, matricula.getNombreEstu());
            ps.setString(2, matricula.getApellidoEstu());
            ps.setBytes(3, matricula.getArchivo());
            ps.setString(4, matricula.getObservacionEstu());
            ps.setString(5, matricula.getObservacionRectora());
            ps.setString(6, matricula.getEstadoMatricula());
            ps.setInt(7, matricula.getAnoMatricula());
            ps.setString(8, matricula.getGradoMatricula());
            ps.setInt(9, matricula.getIdEstudiante());
            ps.setInt(10, matricula.getIdMatricula());

            int filas = ps.executeUpdate();

            System.out.println("Filas actualizadas: " + filas);

            return filas;

        } catch (SQLException e) {
            System.out.println("Error al actualizar matrícula: " + e.getMessage());
            throw e;
        }
    }

    // ELIMINAR
    public void eliminar(int idMatricula) throws SQLException {

        sql = "DELETE FROM matricula WHERE idMatricula = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idMatricula);
            ps.executeUpdate();

            System.out.println("Se eliminó correctamente");

        } catch (SQLException e) {
            System.out.println("Error en la eliminación: " + e.getMessage());
            throw e;
        }
    }

    // ESTADO
    public void estado(int idMatricula, Boolean estadoMatricula) throws SQLException {

        sql = "UPDATE Matricula SET estadoMatricula = ? WHERE idMatricula = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setBoolean(1, estadoMatricula);
            ps.setInt(2, idMatricula);
            ps.executeUpdate();

            System.out.println("Se cambió el estado correctamente");

        } catch (SQLException e) {
            System.out.println("Error en el cambio de estado: " + e.getMessage());
            throw e;
        }
    }

    // =========================================
    // MÉTODOS PARA EL DASHBOARD ADMINISTRATIVO
    // =========================================

    // CONTAR MATRÍCULAS SEGÚN SU ESTADO
    public int contarPorEstado(String estado) throws SQLException {

        String consulta = "SELECT COUNT(*) FROM matricula WHERE estadoMatricula = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(consulta)) {

            ps.setString(1, estado);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }

        return 0;
    }

    // CONTAR TODAS LAS MATRÍCULAS
    public int contarTotal() throws SQLException {

        String consulta = "SELECT COUNT(*) FROM matricula";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(consulta);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1);
            }
        }

        return 0;
    }

    // CONSULTAR LAS ÚLTIMAS CINCO SOLICITUDES
    public List<matriculaVo> listarUltimasSolicitudes() throws SQLException {

        List<matriculaVo> matriculas = new ArrayList<>();

        String consulta = "SELECT idMatricula, fechaMatricula, " +
                          "Nombre_Estudiante, Apellido_Estudiante, " +
                          "estadoMatricula, anoMatricula, gradoMatricula " +
                          "FROM matricula " +
                          "ORDER BY fechaMatricula DESC LIMIT 5";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(consulta);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                matriculaVo fila = new matriculaVo();

                fila.setIdMatricula(rs.getInt("idMatricula"));
                fila.setFechaMatricula(rs.getString("fechaMatricula"));
                fila.setNombreEstu(rs.getString("Nombre_Estudiante"));
                fila.setApellidoEstu(rs.getString("Apellido_Estudiante"));
                fila.setEstadoMatricula(rs.getString("estadoMatricula"));
                fila.setAnoMatricula(rs.getInt("anoMatricula"));
                fila.setGradoMatricula(rs.getString("gradoMatricula"));

                matriculas.add(fila);
            }
        }

        return matriculas;
    }

    // LISTAR MATRÍCULAS DE UN ACUDIENTE
public List<matriculaVo> listarMatriculasPorCorreoAcudiente(String correo)
        throws SQLException {

    List<matriculaVo> matriculas = new ArrayList<>();

    String consulta = "SELECT m.idMatricula, m.fechaMatricula, " +
            "m.Nombre_Estudiante, m.Apellido_Estudiante, " +
            "m.estadoMatricula, m.anoMatricula, " +
            "m.gradoMatricula, m.Observacion_Rectora " +
            "FROM matricula m " +
            "INNER JOIN estudiante e ON m.idEstudiante = e.idEstudiante " +
            "INNER JOIN acudiente a ON e.idAcudiente = a.idAcudiente " +
            "WHERE a.correoAcudiente = ? " +
            "ORDER BY m.fechaMatricula DESC";

    try (Connection con = Conexion.conectar();
         PreparedStatement ps = con.prepareStatement(consulta)) {

        ps.setString(1, correo);

        try (ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                matriculaVo fila = new matriculaVo();

                fila.setIdMatricula(rs.getInt("idMatricula"));
                fila.setFechaMatricula(rs.getString("fechaMatricula"));
                fila.setNombreEstu(rs.getString("Nombre_Estudiante"));
                fila.setApellidoEstu(rs.getString("Apellido_Estudiante"));
                fila.setEstadoMatricula(rs.getString("estadoMatricula"));
                fila.setAnoMatricula(rs.getInt("anoMatricula"));
                fila.setGradoMatricula(rs.getString("gradoMatricula"));
                fila.setObservacionRectora(rs.getString("Observacion_Rectora"));

                matriculas.add(fila);
            }
        }
    }

        return matriculas;
    }
}
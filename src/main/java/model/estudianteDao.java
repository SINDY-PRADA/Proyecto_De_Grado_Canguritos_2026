
package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class estudianteDao {

    // Variables
    Connection con;
    PreparedStatement ps;
    ResultSet rs;
    String sql = null;
    int filas;


    // ==========================================
    // AGREGAR ESTUDIANTE
    // ==========================================

    public int add(estudianteVo estudiante) throws SQLException {

        sql = "INSERT INTO estudiante(nombreEstudiante, apellidoEstudiante, "
                + "tipoDocumento, documentoEstudiante, fechaNacimiento, "
                + "rhEstudiante, ciudadNacimiento, direccionEstudiante, "
                + "sexoEstudiante, estadoEstudiante, idAcudiente) "
                + "VALUES(?,?,?,?,?,?,?,?,?,?,?)";

        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);

            ps.setString(1, estudiante.getNombreEstudiante());
            ps.setString(2, estudiante.getApellidoEstudiante());
            ps.setString(3, estudiante.getTipoDocumento());
            ps.setString(4, estudiante.getDocumentoEstudiante());
            ps.setString(5, estudiante.getFechaNacimiento());
            ps.setString(6, estudiante.getRhEstudiante());
            ps.setString(7, estudiante.getCiudadNacimiento());
            ps.setString(8, estudiante.getDireccionEstudiante());
            ps.setString(9, estudiante.getSexoEstudiante());
            ps.setBoolean(10, estudiante.getEstadoEstudiante());
            ps.setInt(11, estudiante.getIdAcudiente());

            System.out.println(ps);

            filas = ps.executeUpdate();

            System.out.println("Se registró el estudiante correctamente");

        } catch (Exception e) {

            System.out.println("Error en el registro: " + e.getMessage());
            throw new SQLException("No se pudo registrar el estudiante.", e);

        } finally {

            if (ps != null) {
                ps.close();
            }

            if (con != null) {
                con.close();
            }
        }

        return filas;
    }


    // ==========================================
    // LISTAR TODOS LOS ESTUDIANTES
    // ==========================================

    public List<estudianteVo> listar() throws SQLException {

        List<estudianteVo> estudiante = new ArrayList<>();

        sql = "SELECT * FROM estudiante";

        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);

            System.out.println(ps);

            rs = ps.executeQuery();

            while (rs.next()) {

                estudianteVo fila = new estudianteVo();

                fila.setIdEstudiante(rs.getInt("idEstudiante"));
                fila.setNombreEstudiante(rs.getString("nombreEstudiante"));
                fila.setApellidoEstudiante(rs.getString("apellidoEstudiante"));
                fila.setTipoDocumento(rs.getString("tipoDocumento"));
                fila.setDocumentoEstudiante(rs.getString("documentoEstudiante"));
                fila.setFechaNacimiento(rs.getString("fechaNacimiento"));
                fila.setRhEstudiante(rs.getString("rhEstudiante"));
                fila.setCiudadNacimiento(rs.getString("ciudadNacimiento"));
                fila.setDireccionEstudiante(rs.getString("direccionEstudiante"));
                fila.setSexoEstudiante(rs.getString("sexoEstudiante"));
                fila.setEstadoEstudiante(rs.getBoolean("estadoEstudiante"));
                fila.setIdAcudiente(rs.getInt("idAcudiente"));

                estudiante.add(fila);
            }

            System.out.println("Consulta exitosa");

        } catch (Exception e) {

            System.out.println("La consulta no se pudo ejecutar: " + e.getMessage());
            throw new SQLException("No se pudieron listar los estudiantes.", e);

        } finally {

            if (rs != null) {
                rs.close();
            }

            if (ps != null) {
                ps.close();
            }

            if (con != null) {
                con.close();
            }
        }

        return estudiante;
    }


    // ==========================================
    // LISTAR ESTUDIANTE POR ID
    // ==========================================

    public List<estudianteVo> listarEstudiante(int idEstudiante) throws SQLException {

        List<estudianteVo> estudiante = new ArrayList<>();

        sql = "SELECT idEstudiante, nombreEstudiante, apellidoEstudiante, "
                + "documentoEstudiante FROM estudiante WHERE idEstudiante=?";

        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);

            ps.setInt(1, idEstudiante);

            rs = ps.executeQuery();

            while (rs.next()) {

                estudianteVo fila = new estudianteVo();

                fila.setIdEstudiante(rs.getInt("idEstudiante"));
                fila.setNombreEstudiante(rs.getString("nombreEstudiante"));
                fila.setApellidoEstudiante(rs.getString("apellidoEstudiante"));
                fila.setDocumentoEstudiante(rs.getString("documentoEstudiante"));

                estudiante.add(fila);

                System.out.println(fila.getNombreEstudiante());
            }

            System.out.println("Consulta exitosa del estudiante: " + idEstudiante);

        } catch (Exception e) {

            System.out.println("La consulta no pudo ser ejecutada: " + e.getMessage());
            throw new SQLException("No se pudo consultar el estudiante.", e);

        } finally {

            if (rs != null) {
                rs.close();
            }

            if (ps != null) {
                ps.close();
            }

            if (con != null) {
                con.close();
            }
        }

        return estudiante;
    }


    // ==========================================
    // LISTAR ESTUDIANTES DEL ACUDIENTE
    // ==========================================

    public List<estudianteVo> listarEstPorCorreoAcudiente(String correo) throws SQLException {

        List<estudianteVo> estudiante = new ArrayList<>();

        String consulta = "SELECT e.* "
                + "FROM users u "
                + "INNER JOIN acudiente a ON u.username = a.correoAcudiente "
                + "INNER JOIN estudiante e ON a.idAcudiente = e.idAcudiente "
                + "WHERE u.username = ? AND u.nivel = 2 AND u.estadoUsuario = 1";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement sentencia = conexion.prepareStatement(consulta)) {

            sentencia.setString(1, correo);

            try (ResultSet resultado = sentencia.executeQuery()) {

                while (resultado.next()) {

                    estudianteVo fila = new estudianteVo();

                    fila.setIdEstudiante(resultado.getInt("idEstudiante"));
                    fila.setNombreEstudiante(resultado.getString("nombreEstudiante"));
                    fila.setApellidoEstudiante(resultado.getString("apellidoEstudiante"));
                    fila.setTipoDocumento(resultado.getString("tipoDocumento"));
                    fila.setDocumentoEstudiante(resultado.getString("documentoEstudiante"));
                    fila.setFechaNacimiento(resultado.getString("fechaNacimiento"));
                    fila.setRhEstudiante(resultado.getString("rhEstudiante"));
                    fila.setCiudadNacimiento(resultado.getString("ciudadNacimiento"));
                    fila.setDireccionEstudiante(resultado.getString("direccionEstudiante"));
                    fila.setSexoEstudiante(resultado.getString("sexoEstudiante"));
                    fila.setEstadoEstudiante(resultado.getBoolean("estadoEstudiante"));
                    fila.setIdAcudiente(resultado.getInt("idAcudiente"));

                    estudiante.add(fila);
                }
            }

        } catch (Exception e) {

            System.out.println("Error al consultar el estudiante del acudiente: " + e.getMessage());

            throw new SQLException(
                    "No se pudo consultar el estudiante asociado al acudiente.", e
            );
        }

        return estudiante;
    }


    // ==========================================
    // LISTAR ESTUDIANTE PARA EDICIÓN
    // ==========================================

    public List<estudianteVo> listarEstudiantes(int idEstudiante) throws SQLException {

        List<estudianteVo> estudiante = new ArrayList<>();

        sql = "SELECT * FROM estudiante WHERE idEstudiante=?";

        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);

            ps.setInt(1, idEstudiante);

            rs = ps.executeQuery();

            while (rs.next()) {

                estudianteVo fila = new estudianteVo();

                fila.setIdEstudiante(rs.getInt("idEstudiante"));
                fila.setNombreEstudiante(rs.getString("nombreEstudiante"));
                fila.setApellidoEstudiante(rs.getString("apellidoEstudiante"));
                fila.setTipoDocumento(rs.getString("tipoDocumento"));
                fila.setDocumentoEstudiante(rs.getString("documentoEstudiante"));
                fila.setFechaNacimiento(rs.getString("fechaNacimiento"));
                fila.setRhEstudiante(rs.getString("rhEstudiante"));
                fila.setCiudadNacimiento(rs.getString("ciudadNacimiento"));
                fila.setDireccionEstudiante(rs.getString("direccionEstudiante"));
                fila.setSexoEstudiante(rs.getString("sexoEstudiante"));
                fila.setEstadoEstudiante(rs.getBoolean("estadoEstudiante"));
                fila.setIdAcudiente(rs.getInt("idAcudiente"));

                estudiante.add(fila);
            }

            System.out.println("Consulta exitosa del estudiante para edición: " + idEstudiante);

        } catch (Exception e) {

            System.out.println("La consulta no pudo ser ejecutada: " + e.getMessage());
            throw new SQLException("No se pudo cargar el estudiante para edición.", e);

        } finally {

            if (rs != null) {
                rs.close();
            }

            if (ps != null) {
                ps.close();
            }

            if (con != null) {
                con.close();
            }
        }

        return estudiante;
    }


    // ==========================================
    // ACTUALIZAR ESTUDIANTE DESDE ADMINISTRACIÓN
    // ==========================================

    public int actualizar(estudianteVo estudiante) throws SQLException {

        sql = "UPDATE estudiante SET "
                + "nombreEstudiante=?, "
                + "apellidoEstudiante=?, "
                + "tipoDocumento=?, "
                + "documentoEstudiante=?, "
                + "fechaNacimiento=?, "
                + "rhEstudiante=?, "
                + "ciudadNacimiento=?, "
                + "direccionEstudiante=?, "
                + "sexoEstudiante=?, "
                + "estadoEstudiante=? "
                + "WHERE idEstudiante=?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement sentencia = conexion.prepareStatement(sql)) {

            sentencia.setString(1, estudiante.getNombreEstudiante());
            sentencia.setString(2, estudiante.getApellidoEstudiante());
            sentencia.setString(3, estudiante.getTipoDocumento());
            sentencia.setString(4, estudiante.getDocumentoEstudiante());
            sentencia.setString(5, estudiante.getFechaNacimiento());
            sentencia.setString(6, estudiante.getRhEstudiante());
            sentencia.setString(7, estudiante.getCiudadNacimiento());
            sentencia.setString(8, estudiante.getDireccionEstudiante());
            sentencia.setString(9, estudiante.getSexoEstudiante());
            sentencia.setBoolean(10, estudiante.getEstadoEstudiante());
            sentencia.setInt(11, estudiante.getIdEstudiante());

            filas = sentencia.executeUpdate();

            System.out.println("Filas actualizadas: " + filas);
            System.out.println("Se editó el estudiante correctamente.");

        } catch (SQLException e) {

            System.out.println("Error al editar estudiante: " + e.getMessage());

            throw new SQLException(
                    "No se pudo actualizar la información del estudiante.", e
            );
        }

        return filas;
    }


    // ==========================================
    // ACTUALIZAR ESTUDIANTE DESDE ACUDIENTE
    // ==========================================

    public int actualizarEst(estudianteVo estudiante) throws SQLException {

        sql = "UPDATE estudiante SET nombreEstudiante=?, "
                + "apellidoEstudiante=?, tipoDocumento=?, documentoEstudiante=?, "
                + "fechaNacimiento=?, rhEstudiante=?, ciudadNacimiento=?, "
                + "direccionEstudiante=?, sexoEstudiante=? "
                + "WHERE idEstudiante=?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement sentencia = conexion.prepareStatement(sql)) {

            sentencia.setString(1, estudiante.getNombreEstudiante());
            sentencia.setString(2, estudiante.getApellidoEstudiante());
            sentencia.setString(3, estudiante.getTipoDocumento());
            sentencia.setString(4, estudiante.getDocumentoEstudiante());
            sentencia.setString(5, estudiante.getFechaNacimiento());
            sentencia.setString(6, estudiante.getRhEstudiante());
            sentencia.setString(7, estudiante.getCiudadNacimiento());
            sentencia.setString(8, estudiante.getDireccionEstudiante());
            sentencia.setString(9, estudiante.getSexoEstudiante());
            sentencia.setInt(10, estudiante.getIdEstudiante());

            filas = sentencia.executeUpdate();

            System.out.println("Filas actualizadas desde acudiente: " + filas);

        } catch (SQLException e) {

            System.out.println("Error al editar estudiante: " + e.getMessage());

            throw new SQLException("No se pudo actualizar el estudiante.", e);
        }

        return filas;
    }


    // ==========================================
    // ELIMINAR ESTUDIANTE
    // ==========================================

    public void eliminar(int idEstudiante) throws SQLException {

        String consulta = "DELETE FROM estudiante WHERE idEstudiante = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement sentencia = conexion.prepareStatement(consulta)) {

            sentencia.setInt(1, idEstudiante);

            int filasEliminadas = sentencia.executeUpdate();

            if (filasEliminadas == 0) {
                throw new SQLException(
                        "No se encontró el estudiante que deseas eliminar."
                );
            }

            System.out.println("Estudiante eliminado correctamente.");

        } catch (SQLException e) {

            if (e.getErrorCode() == 1451) {
                throw new SQLException(
                        "No se puede eliminar este estudiante porque tiene matrículas registradas."
                );
            }

            System.out.println("Error en la eliminación: " + e.getMessage());

            throw e;
        }
    }


    // ==========================================
    // CAMBIAR ESTADO DEL ESTUDIANTE
    // ==========================================

    public void estado(int idEstudiante, Boolean estadoEstudiante) throws SQLException {

        sql = "UPDATE estudiante SET estadoEstudiante=? WHERE idEstudiante=?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement sentencia = conexion.prepareStatement(sql)) {

            sentencia.setBoolean(1, estadoEstudiante);
            sentencia.setInt(2, idEstudiante);

            sentencia.executeUpdate();

            System.out.println(
                    "Se cambió el estado a " + estadoEstudiante + " correctamente."
            );

        } catch (SQLException e) {

            System.out.println("Error en el cambio de estado: " + e.getMessage());

            throw e;
        }
    }
}

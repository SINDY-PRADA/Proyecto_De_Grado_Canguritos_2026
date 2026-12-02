
package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class preguntasFrecuentesDao {

    // Método auxiliar para convertir un registro de MySQL en un objeto
    private preguntasFrecuentesVo mapearPregunta(ResultSet rs)
            throws Exception {

        preguntasFrecuentesVo pregunta = new preguntasFrecuentesVo();

        pregunta.setIdPregunta(rs.getInt("idPregunta"));
        pregunta.setPregunta(rs.getString("pregunta"));
        pregunta.setRespuesta(rs.getString("respuesta"));
        pregunta.setCategoria(rs.getString("categoria"));
        pregunta.setEstado(rs.getInt("estado"));
        pregunta.setFechaRegistro(rs.getString("fechaRegistro"));
        pregunta.setPalabrasClave(rs.getString("palabrasClave"));

        return pregunta;
    }

    // Listar preguntas frecuentes activas para el chatbot
    public List<preguntasFrecuentesVo> listarActivas() {

        List<preguntasFrecuentesVo> lista = new ArrayList<>();

        String sql = "SELECT * FROM preguntas_frecuentes "
                   + "WHERE estado = 1 ORDER BY idPregunta DESC";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(mapearPregunta(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }


    // Listar todas las preguntas para identificar las inactivas
    public List<preguntasFrecuentesVo> listarTodasParaChat() {

        List<preguntasFrecuentesVo> lista = new ArrayList<>();

        String sql = "SELECT * FROM preguntas_frecuentes "
                   + "ORDER BY idPregunta DESC";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(mapearPregunta(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }


    // Listar todas las preguntas para el administrador
    public List<preguntasFrecuentesVo> listarTodas() {

        List<preguntasFrecuentesVo> lista = new ArrayList<>();

        String sql = "SELECT * FROM preguntas_frecuentes "
                   + "ORDER BY idPregunta DESC";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(mapearPregunta(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }

    // Registrar una nueva pregunta frecuente
    public boolean registrar(preguntasFrecuentesVo pregunta) {

        String sql = "INSERT INTO preguntas_frecuentes "
                   + "(pregunta, respuesta, categoria, estado, palabrasClave) "
                   + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, pregunta.getPregunta());
            ps.setString(2, pregunta.getRespuesta());
            ps.setString(3, pregunta.getCategoria());
            ps.setInt(4, pregunta.getEstado());
            ps.setString(5, pregunta.getPalabrasClave());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Consultar una pregunta por su ID
    public preguntasFrecuentesVo consultar(int idPregunta) {

        preguntasFrecuentesVo pregunta = null;

        String sql = "SELECT * FROM preguntas_frecuentes "
                   + "WHERE idPregunta = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idPregunta);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    pregunta = mapearPregunta(rs);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return pregunta;
    }

    // Actualizar una pregunta frecuente
    public boolean actualizar(preguntasFrecuentesVo pregunta) {

        String sql = "UPDATE preguntas_frecuentes SET "
                   + "pregunta = ?, respuesta = ?, categoria = ?, "
                   + "estado = ?, palabrasClave = ? "
                   + "WHERE idPregunta = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, pregunta.getPregunta());
            ps.setString(2, pregunta.getRespuesta());
            ps.setString(3, pregunta.getCategoria());
            ps.setInt(4, pregunta.getEstado());
            ps.setString(5, pregunta.getPalabrasClave());
            ps.setInt(6, pregunta.getIdPregunta());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Desactivar una pregunta sin eliminarla de la base de datos
    public boolean desactivar(int idPregunta) {

        String sql = "UPDATE preguntas_frecuentes "
                   + "SET estado = 0 WHERE idPregunta = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idPregunta);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
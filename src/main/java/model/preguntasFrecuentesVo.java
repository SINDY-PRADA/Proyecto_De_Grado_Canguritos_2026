
package model;

public class preguntasFrecuentesVo {

    private int idPregunta;
    private String pregunta;
    private String respuesta;
    private String categoria;
    private int estado;
    private String fechaRegistro;
    private String palabrasClave;

    public preguntasFrecuentesVo() {
    }

    public preguntasFrecuentesVo(int idPregunta, String pregunta,
            String respuesta, String categoria, int estado,
            String fechaRegistro, String palabrasClave) {

        this.idPregunta = idPregunta;
        this.pregunta = pregunta;
        this.respuesta = respuesta;
        this.categoria = categoria;
        this.estado = estado;
        this.fechaRegistro = fechaRegistro;
        this.palabrasClave = palabrasClave;
    }

    public int getIdPregunta() {
        return idPregunta;
    }

    public void setIdPregunta(int idPregunta) {
        this.idPregunta = idPregunta;
    }

    public String getPregunta() {
        return pregunta;
    }

    public void setPregunta(String pregunta) {
        this.pregunta = pregunta;
    }

    public String getRespuesta() {
        return respuesta;
    }

    public void setRespuesta(String respuesta) {
        this.respuesta = respuesta;
    }

    public String getCategoria() {
        return categoria;
    }

    public void setCategoria(String categoria) {
        this.categoria = categoria;
    }

    public int getEstado() {
        return estado;
    }

    public void setEstado(int estado) {
        this.estado = estado;
    }

    public String getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(String fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }

    public String getPalabrasClave() {
        return palabrasClave;
    }

    public void setPalabrasClave(String palabrasClave) {
        this.palabrasClave = palabrasClave;
    }
}

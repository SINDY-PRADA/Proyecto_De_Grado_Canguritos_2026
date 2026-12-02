
package model;

public class matriculaVo {

    private int idMatricula;
    private String fechaMatricula;
    private String Nombre_Estudiante;
    private String Apellido_Estudiante;
    private byte[] Archivo_pdf;
    private String Observacion_Estudiante;
    private String Observacion_Rectora;
    private String estadoMatricula;
    private int anoMatricula;
    private String gradoMatricula;
    private int idEstudiante;

    public matriculaVo() {
    }

    public matriculaVo(int idMatricula, String fechaMatricula,
            String Nombre_Estudiante, String Apellido_Estudiante,
            byte[] Archivo_pdf, String Observacion_Estudiante,
            String Observacion_Rectora, String estadoMatricula,
            int anoMatricula, String gradoMatricula, int idEstudiante) {

        this.idMatricula = idMatricula;
        this.fechaMatricula = fechaMatricula;
        this.Nombre_Estudiante = Nombre_Estudiante;
        this.Apellido_Estudiante = Apellido_Estudiante;
        this.Archivo_pdf = Archivo_pdf;
        this.Observacion_Estudiante = Observacion_Estudiante;
        this.Observacion_Rectora = Observacion_Rectora;
        this.estadoMatricula = estadoMatricula;
        this.anoMatricula = anoMatricula;
        this.gradoMatricula = gradoMatricula;
        this.idEstudiante = idEstudiante;
    }

    public int getIdMatricula() {
        return idMatricula;
    }

    public void setIdMatricula(int idMatricula) {
        this.idMatricula = idMatricula;
    }

    public String getFechaMatricula() {
        return fechaMatricula;
    }

    public void setFechaMatricula(String fechaMatricula) {
        this.fechaMatricula = fechaMatricula;
    }

    public String getNombreEstu() {
        return Nombre_Estudiante;
    }

    public void setNombreEstu(String Nombre_Estudiante) {
        this.Nombre_Estudiante = Nombre_Estudiante;
    }

    public String getApellidoEstu() {
        return Apellido_Estudiante;
    }

    public void setApellidoEstu(String Apellido_Estudiante) {
        this.Apellido_Estudiante = Apellido_Estudiante;
    }

    public byte[] getArchivo() {
        return Archivo_pdf;
    }

    public void setArchivo(byte[] Archivo_pdf) {
        this.Archivo_pdf = Archivo_pdf;
    }

    public String getObservacionEstu() {
        return Observacion_Estudiante;
    }

    public void setObservacionEstu(String Observacion_Estudiante) {
        this.Observacion_Estudiante = Observacion_Estudiante;
    }

    public String getObservacionRectora() {
        return Observacion_Rectora;
    }

    public void setObservacionRectora(String Observacion_Rectora) {
        this.Observacion_Rectora = Observacion_Rectora;
    }

    public String getEstadoMatricula() {
        return estadoMatricula;
    }

    public void setEstadoMatricula(String estadoMatricula) {
        this.estadoMatricula = estadoMatricula;
    }

    public int getAnoMatricula() {
        return anoMatricula;
    }

    public void setAnoMatricula(int anoMatricula) {
        this.anoMatricula = anoMatricula;
    }

    public String getGradoMatricula() {
        return gradoMatricula;
    }

    public void setGradoMatricula(String gradoMatricula) {
        this.gradoMatricula = gradoMatricula;
    }

    public int getIdEstudiante() {
        return idEstudiante;
    }

    public void setIdEstudiante(int idEstudiante) {
        this.idEstudiante = idEstudiante;
    }
}
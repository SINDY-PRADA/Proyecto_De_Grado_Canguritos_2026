CREATE DATABASE bdcanguritoskindergarten;
USE bdcanguritoskindergarten;


-- ============================================
-- 1. TABLA ACUDIENTE
-- ============================================

CREATE TABLE acudiente (
    idAcudiente INT(11) NOT NULL AUTO_INCREMENT,
    parentescoAcudiente VARCHAR(30) NOT NULL,
    nombreAcudiente VARCHAR(50) NOT NULL,
    apellidoAcudiente VARCHAR(50) NOT NULL,
    tipoDocumento VARCHAR(30) NOT NULL,
    documentoAcudiente VARCHAR(30) NOT NULL,
    profesionAcudiente VARCHAR(50) DEFAULT NULL,
    telefonoAcudiente VARCHAR(20) NOT NULL,
    direccionAcudiente VARCHAR(100) NOT NULL,
    correoAcudiente VARCHAR(100) NOT NULL,
    estadoAcudiente TINYINT(1) DEFAULT 1,

    PRIMARY KEY (idAcudiente),
    UNIQUE KEY uq_documento_acudiente (documentoAcudiente),
    UNIQUE KEY uq_correo_acudiente (correoAcudiente)
) ENGINE=InnoDB;


-- ============================================
-- 2. TABLA ESTUDIANTE
-- ============================================

CREATE TABLE estudiante (
    idEstudiante INT(11) NOT NULL AUTO_INCREMENT,
    nombreEstudiante VARCHAR(50) NOT NULL,
    apellidoEstudiante VARCHAR(50) NOT NULL,
    tipoDocumento VARCHAR(30) NOT NULL,
    documentoEstudiante VARCHAR(30) NOT NULL,
    fechaNacimiento DATE NOT NULL,
    rhEstudiante VARCHAR(5) DEFAULT NULL,
    ciudadNacimiento VARCHAR(50) DEFAULT NULL,
    direccionEstudiante VARCHAR(100) NOT NULL,
    sexoEstudiante VARCHAR(20) NOT NULL,
    estadoEstudiante TINYINT(1) DEFAULT 1,
    idAcudiente INT(11) NOT NULL,

    PRIMARY KEY (idEstudiante),
    UNIQUE KEY uq_documento_estudiante (documentoEstudiante),
    KEY idx_estudiante_acudiente (idAcudiente),

    CONSTRAINT fk_estudiante_acudiente
        FOREIGN KEY (idAcudiente)
        REFERENCES acudiente(idAcudiente)
        ON DELETE NO ACTION
        ON UPDATE CASCADE
) ENGINE=InnoDB;


-- ============================================
-- 3. TABLA AÑO LECTIVO
-- Se conserva independiente.
-- No tiene relación con matrícula.
-- ============================================

CREATE TABLE anolectivo (
    idAnolectivo INT(11) NOT NULL AUTO_INCREMENT,
    anoLectivo YEAR NOT NULL,

    PRIMARY KEY (idAnolectivo),
    UNIQUE KEY uq_ano_lectivo (anoLectivo)
) ENGINE=InnoDB;


-- ============================================
-- 4. TABLA MATRÍCULA
-- ============================================

CREATE TABLE matricula (
    idMatricula INT(11) NOT NULL AUTO_INCREMENT,
    fechaMatricula TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    Nombre_Estudiante VARCHAR(50) NOT NULL,
    Apellido_Estudiante VARCHAR(50) NOT NULL,

    Archivo_pdf LONGBLOB NOT NULL,

    Observacion_Estudiante TEXT NOT NULL,
    Observacion_Rectora TEXT DEFAULT NULL,

    estadoMatricula VARCHAR(20) DEFAULT 'En revision',

    anoMatricula YEAR NOT NULL,
    gradoMatricula VARCHAR(20) NOT NULL,

    idEstudiante INT(11) NOT NULL,

    PRIMARY KEY (idMatricula),

    UNIQUE KEY uq_estudiante_ano (idEstudiante, anoMatricula),

    KEY idx_matricula_estudiante (idEstudiante),

    CONSTRAINT fk_matricula_estudiante
        FOREIGN KEY (idEstudiante)
        REFERENCES estudiante(idEstudiante)
        ON DELETE NO ACTION
        ON UPDATE CASCADE
) ENGINE=InnoDB;


-- ============================================
-- 5. TABLA USERS
-- ============================================

CREATE TABLE users (
    idUsuario INT(11) NOT NULL AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    pass VARCHAR(255) NOT NULL,
    estadoUsuario TINYINT(1) DEFAULT 1,
    nivel INT(11) NOT NULL,

    PRIMARY KEY (idUsuario),
    UNIQUE KEY uq_username (username)
) ENGINE=InnoDB;


-- ============================================
-- 5. TABLA PREGUNTAS FRECUENTES CHATBOT
-- ============================================

CREATE TABLE preguntas_frecuentes (
    idPregunta INT AUTO_INCREMENT PRIMARY KEY,
    pregunta VARCHAR(500) NOT NULL,
    respuesta TEXT NOT NULL,
    categoria VARCHAR(100),
    estado TINYINT(1) NOT NULL DEFAULT 1,
    fechaRegistro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_unicode_ci;
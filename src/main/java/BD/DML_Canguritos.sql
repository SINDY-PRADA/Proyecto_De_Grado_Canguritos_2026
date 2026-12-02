USE bdcanguritoskindergarten;

-- ============================================
-- 1. REGISTROS DE ACUDIENTES
-- ============================================

INSERT INTO acudiente (
    idAcudiente, parentescoAcudiente, nombreAcudiente,
    apellidoAcudiente, tipoDocumento, documentoAcudiente,
    profesionAcudiente, telefonoAcudiente,
    direccionAcudiente, correoAcudiente, estadoAcudiente
) VALUES
(19, 'Padre', 'Jose Alberto', 'Lopez Perez', 'CC',
 '527496613', 'Operario', '3004199652',
 'Cll 128#82-20', 'JoseAlberto@gmail.com', 1),

(20, 'Madre', 'Jessica Fernanda', 'Bautista Ramirez', 'CC',
 '52125203', 'Enfermera', '3506700708',
 'TTr 61A bis#19', 'Jbautista@gmail.com', 1),

(21, 'Abuelo', 'Jose Fernando', 'Rojas Barragan', 'CC',
 '1025460771', 'Pintor', '3212805441',
 'Cll 32bis #12-54', 'FernandoRojas234@gmail.com', 1),

(22, 'Madre', 'Maria Angelica', 'Lopez Alvarado', 'CC',
 '1039509796', 'Pediatra', '3004445678',
 'Tr 28bis #90-52', 'AngelicaM12@gmail.com', 1),

(23, 'Abuela', 'Sandra Milena', 'Rojas Gomez', 'CC',
 '1010339736', 'Chef', '3101572620',
 'Tr 20A#32-10', 'Sandra323@gmail.com', 1),

(24, 'Madre', 'Andrea Fernanda', 'Lopez Suarez', 'CC',
 '91456674', 'Operaria', '3212993713',
 'Calle 30b #35-9', 'FernandaLozano@gmail.com', 1);


-- ============================================
-- 2. REGISTROS DE ESTUDIANTES
-- ============================================

INSERT INTO estudiante (
    idEstudiante, nombreEstudiante, apellidoEstudiante,
    tipoDocumento, documentoEstudiante, fechaNacimiento,
    rhEstudiante, ciudadNacimiento, direccionEstudiante,
    sexoEstudiante, estadoEstudiante, idAcudiente
) VALUES
(22, 'Juan Andres', 'Lopez Fonseca', 'RC',
 '1033689735', '2018-05-17', 'AB+', 'Bogota',
 'Cll 128#82-20', 'Masculino', 1, 19),

(23, 'Sara Sofia', 'Rojas Ramirez', 'TI',
 '1033652521', '2017-11-09', 'A+', 'Bogota',
 'Tr 61A bis#19', 'Femenino', 1, 20),

(24, 'Juan Camilo', 'Pulido Martinez', 'NIUP',
 '1032754134', '2018-12-12', 'A-', 'Bogota',
 'Cll 32bis #12-54', 'Masculino', 1, 21),

(25, 'Juan Sebastian', 'Martinez Alvarado', 'TI',
 '1023722193', '2019-01-18', 'O+', 'Bogota',
 'Tr 28bis #12-52', 'Masculino', 1, 22),

(26, 'Ana Maria', 'Rincon Gomez', 'TI',
 '1033752125', '2017-01-18', 'O+', 'Bogota',
 'Cll 42#15-34', 'Femenino', 1, 23),

(27, 'Anguie Vanesa', 'Velandia Suarez', 'TI',
 '1093752120', '2019-12-12', 'O+', 'Bogota',
 'Cll 128#104A', 'Femenino', 1, 24);


-- ============================================
-- 3. REGISTROS DE USUARIOS
-- ============================================

INSERT INTO users (
    idUsuario, username, pass, estadoUsuario, nivel
) VALUES
(11, 'AngelicaPalacios@gmail.com', '91277873', 1, 1),
(12, 'JoseAlberto@gmail.com', '1033752130', 1, 2),
(13, 'Jbautista@gmail.com', '1033652521', 1, 2),
(14, 'FernandoRojas234@gmail.com', '1032754134', 1, 2),
(15, 'AngelicaM12@gmail.com', '1023722193', 1, 2),
(16, 'Sandra323@gmail.com', '1033752125', 1, 2),
(17, 'FernandaLozano@gmail.com', '1093752120', 1, 2);


-- ============================================
-- 4. REGISTROS DE PREGUNTAS FRECUENTES
-- ============================================

INSERT INTO preguntas_frecuentes
(pregunta, respuesta, categoria, estado, palabrasClave)
VALUES

(
'¿Qué documentos necesito para la matrícula?',
'Para realizar el proceso de matrícula debes presentar los siguientes documentos: copia del registro civil de nacimiento del estudiante, copia del documento de identidad del acudiente, copia del carné de vacunas al día y/o reporte del PAI, y copia del certificado de afiliación a una EPS con fecha reciente.',
'Documentos', 1,
'documentos, papeles, registro civil, vacunas, EPS, identidad, acudiente'
),

(
'¿Cuáles son los requisitos para inscribir a mi hijo?',
'Para inscribir a tu hijo debes tener en cuenta que la institución recibe niños desde los 3 años y ofrece los grados Prejardín y Jardín. Además, debes presentar la documentación solicitada para el proceso de matrícula.',
'Requisitos', 1,
'requisitos, condiciones, inscribir, inscripción, matricular, niño, hijo'
),

(
'¿Cómo puedo solicitar un cupo?',
'Puedes solicitar un cupo a través de nuestra plataforma de matrícula. Ingresa con tu cuenta, completa la información solicitada y adjunta los documentos requeridos para enviar tu solicitud.',
'Solicitud', 1,
'solicitar, cupo, vacante, disponibilidad, inscripción, ingresar'
),

(
'¿Cómo es el proceso de matrícula?',
'El proceso consiste en ingresar a la plataforma, diligenciar el formulario con los datos del estudiante, adjuntar los documentos solicitados y enviar la solicitud. Posteriormente, la institución revisará la información y actualizará el estado de la matrícula.',
'Proceso de matrícula', 1,
'proceso, pasos, procedimiento, matrícula, matricular, realizar'
),

(
'¿Dónde puedo realizar la inscripción?',
'Puedes realizar la inscripción a través de la plataforma virtual de Canguritos Kindergarten, ingresando desde nuestra página principal.',
'Inscripción', 1,
'dónde, plataforma, página, sitio, inscripción, ingresar'
),

(
'¿Cómo puedo saber si mi matrícula fue aprobada?',
'Puedes consultar el estado de tu solicitud desde la plataforma. Si aparece como "Aprobada", significa que la institución ha aceptado tu solicitud de matrícula.',
'Estado de matrícula', 1,
'aprobada, aprobación, aceptada, resultado, matrícula, solicitud'
),

(
'¿Qué sucede después de enviar los documentos?',
'Una vez enviada la solicitud, la institución revisará la información y los documentos adjuntos. Después, podrás consultar el resultado desde el apartado de seguimiento de matrículas.',
'Proceso de matrícula', 1,
'después, enviar, enviados, documentos, solicitud, revisión'
),

(
'¿Qué grados ofrece Canguritos Kindergarten?',
'Actualmente, Canguritos Kindergarten ofrece los grados Prejardín y Jardín.',
'Grados', 1,
'grados, niveles, prejardín, jardín, cursos, ofrece'
),

(
'¿Desde qué edad reciben niños?',
'La institución recibe niños a partir de los 3 años de edad.',
'Edad de ingreso', 1,
'edad, años, niño, niños, reciben, tres'
),

(
'¿Cuándo comienzan las matrículas?',
'El proceso de matrículas comienza durante la primera semana de octubre de cada año.',
'Fechas de matrícula', 1,
'cuándo, fechas, inicio, comienzan, octubre, matrículas'
),

(
'¿Puedo matricular a más de un hijo?',
'¡Claro que sí! Puedes realizar el proceso de matrícula para más de un hijo desde tu cuenta. Recuerda diligenciar la información y registrar una solicitud independiente para cada estudiante.',
'Proceso de matrícula', 1,
'varios, hijos, hermanos, dos, más, estudiantes'
),

(
'¿Cuánto tiempo tarda la revisión de la matrícula?',
'El tiempo de revisión depende de la verificación de la información y los documentos enviados. Puedes consultar periódicamente el estado de tu solicitud desde la plataforma.',
'Seguimiento', 1,
'tiempo, demora, tarda, revisión, espera, respuesta'
),

(
'¿Qué debo hacer si mi matrícula es rechazada?',
'Si tu solicitud aparece como "Rechazada", consulta la observación registrada por la institución para conocer el motivo. Si necesitas más información, comunícate con el personal administrativo.',
'Estado de matrícula', 1,
'rechazada, rechazo, negada, motivo, observación, corregir'
),

(
'¿Cómo puedo consultar el estado de mi solicitud de matrícula?',
'Ingresa a la plataforma con tu cuenta y dirígete al apartado "Seguimiento de matrículas". Allí podrás consultar el estado de tu solicitud.',
'Seguimiento', 1,
'estado, consultar, seguimiento, solicitud, matrícula, revisar'
),

(
'¿Puedo corregir los datos si cometí un error al diligenciar el formulario?',
'Si identificas un error después de enviar tu solicitud, comunícate con la institución para informar los datos que necesitas corregir y recibir orientación sobre cómo proceder.',
'Corrección de datos', 1,
'corregir, modificar, cambiar, error, datos, formulario, información'
),

(
'¿Qué pasa si no entrego todos los documentos?',
'Si no adjuntas todos los documentos solicitados, tu solicitud podría presentar inconvenientes durante la revisión. Te recomendamos verificar que la documentación esté completa antes de enviarla.',
'Documentos', 1,
'faltan, documentos, incompletos, entregar, adjuntar, requisitos'
),

(
'¿Puedo realizar la matrícula de forma presencial?',
'¡Sí! Puedes realizar el proceso de matrícula de forma presencial en Canguritos Kindergarten o a través de nuestra plataforma virtual.',
'Proceso de matrícula', 1,
'presencial, personalmente, institución, plataforma, matrícula'
),

(
'¿Cómo puedo registrarme en la plataforma?',
'Para acceder a la plataforma necesitas una cuenta de usuario. Si aún no tienes tus credenciales de acceso, comunícate con la institución para recibir orientación sobre el registro.',
'Plataforma', 1,
'registrarme, registro, cuenta, usuario, credenciales, plataforma'
),

(
'¿Qué hago si olvidé adjuntar un documento a mi matrícula?',
'Si olvidaste adjuntar un documento o cargaste uno incorrecto, puedes ingresar nuevamente a la plataforma y adjuntar el archivo correspondiente en tu solicitud de matrícula.',
'Documentos', 1,
'olvidé, adjuntar, archivo, documento, cargar, subir, reemplazar'
),

(
'¿La matrícula tiene algún costo?',
'No, el proceso de matrícula no tiene ningún costo.',
'Costos', 1,
'costo, cuesta, precio, valor, dinero, gratis, gratuita, pago'
);


-- ============================================
-- 5. VERIFICACIÓN DE REGISTROS
-- ============================================

SELECT * FROM acudiente;
SELECT * FROM estudiante;
SELECT * FROM users;
SELECT * FROM matricula;
SELECT * FROM anolectivo;
SELECT * FROM preguntas_frecuentes;

-- Verificar relación entre acudientes y estudiantes
SELECT
    e.idEstudiante,
    e.nombreEstudiante,
    e.apellidoEstudiante,
    a.nombreAcudiente,
    a.apellidoAcudiente,
    a.correoAcudiente
FROM estudiante e
INNER JOIN acudiente a
    ON e.idAcudiente = a.idAcudiente;

# 🦘 Canguritos Kindergarten

**Sistema web para la gestión del proceso de matrículas infantiles del jardín Canguritos Kindergarten.**

## 📌 Descripción del proyecto

Canguritos Kindergarten es una aplicación web desarrollada como proyecto de grado, cuyo propósito es facilitar y organizar el proceso de matrículas infantiles, permitiendo gestionar la información de los estudiantes, acudientes y solicitudes de matrícula.

El sistema cuenta con diferentes funcionalidades para los usuarios administrativos y los acudientes, además de un chatbot que permite consultar información sobre el proceso de matrícula.

## 🎯 Objetivo

Desarrollar un sistema web que facilite la gestión de matrículas infantiles, optimizando el registro de información, la administración de solicitudes y el seguimiento del estado de las matrículas.

## ⚙️ Tecnologías utilizadas

- **Java:** lenguaje de programación.
- **Maven:** gestión de dependencias y construcción del proyecto.
- **JSP:** desarrollo de interfaces web dinámicas.
- **Servlets:** procesamiento de solicitudes.
- **MySQL:** gestión de la base de datos.
- **Apache Tomcat 8.5.50:** servidor de aplicaciones.
- **HTML5, CSS3 y JavaScript:** desarrollo de interfaces y funcionalidades.

## 🚀 Funcionalidades principales

### 👩‍💼 Administrador / Rectora
- Inicio y cierre de sesión.
- Administración de estudiantes y acudientes.
- Gestión de solicitudes de matrícula.
- Consulta y actualización del estado de las matrículas.
- Aprobación y rechazo de solicitudes.
- Administración de preguntas frecuentes del chatbot.

### 👨‍👩‍👧 Acudientes
- Inicio de sesión.
- Registro y consulta de información de estudiantes.
- Diligenciamiento de solicitudes de matrícula.
- Adjuntar documentos en formato PDF.
- Seguimiento del estado de las solicitudes.
- Consulta de preguntas frecuentes mediante el chatbot.

### 🤖 Chatbot
- Consulta de información sobre el proceso de matrícula.
- Respuestas sobre documentos y requisitos.
- Información sobre grados, edades y costos.
- Orientación sobre el seguimiento de solicitudes.

## 🗄️ Base de datos

El proyecto utiliza MySQL y cuenta con las siguientes tablas:

- `acudiente`
- `estudiante`
- `anolectivo`
- `matricula`
- `users`
- `preguntas_frecuentes`

Los scripts de creación y registro de la base de datos se encuentran en la carpeta `BD`:

- `DDL_Canguritos.sql`
- `DML_Canguritos.sql`

## 💻 Requisitos para ejecutar el proyecto

- JDK 11 o compatible con la configuración del proyecto.
- Apache Maven.
- Apache Tomcat 8.5.50.
- MySQL Server.
- IDE compatible con proyectos Java Maven, como Eclipse o Visual Studio Code.

## 🔧 Instalación y configuración

1. Clonar el repositorio:

   ```bash
   git clone https://github.com/SINDY-PRADA/Proyecto_Grado_Canguritos_2026.git
   ```

2. Abrir el proyecto desde el IDE.

3. Crear la base de datos MySQL ejecutando el script DDL ubicado en la carpeta `BD`.

4. Ejecutar el script DML para insertar los registros iniciales.

5. Configurar los datos de conexión a MySQL en la clase de conexión del proyecto.

6. Verificar la configuración de Apache Tomcat.

7. Compilar y ejecutar el proyecto mediante Maven y desplegarlo en Tomcat.

8. Acceder desde el navegador utilizando la dirección local correspondiente, por ejemplo:

   `http://localhost:8080/demo/`

## 📂 Estructura general del proyecto

```text
Proyecto-Grado-Canguritos/
│
├── BD/
│   ├── DDL_Canguritos.sql
│   ├── DML_Canguritos.sql
│
├── src/
│   └── main/
│       ├── java/
│       │   ├── controller/
│       │   └── model/
│       │
│       └── webapp/
│           ├── assets/
│           ├── views/
│           ├── WEB-INF/
│           └── index.jsp
│
├── pom.xml
├── .gitignore
└── README.md
```

## 👩‍💻 Proyecto académico

**Proyecto de grado – Canguritos Kindergarten.**

Desarrollo de un sistema web para apoyar la gestión administrativa y el proceso de matrículas infantiles.

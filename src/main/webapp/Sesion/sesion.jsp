<%
    // Evitar que el navegador almacene páginas privadas
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // Comprobar si existe una sesión activa
    HttpSession sesion = request.getSession(false);

    if (sesion == null || sesion.getAttribute("username") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // Obtener el usuario que inició sesión
    String nombre = String.valueOf(sesion.getAttribute("username"));
%>
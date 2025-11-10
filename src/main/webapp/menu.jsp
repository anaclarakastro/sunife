<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>
<%
    String usuarioNome = (String) session.getAttribute("usuarioNome");
    String usuarioEmail = (String) session.getAttribute("usuarioEmail");
    boolean isAdmin = usuarioEmail != null && usuarioEmail.equals("admin@sistema.com");
%>
<html>
<head>
    <title>Menu - Sistema de Cursos</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="sidebar">
        <a href="index.jsp">Início</a>
        <a href="listarCursos.jsp">Listar Cursos</a>

        <% if (isAdmin) { %>
            <a href="cadastrarCurso.jsp">Cadastrar Curso</a>
        <% } %>

        <a href="logout.jsp">Sair</a>

        <% if (usuarioNome != null) { %>
            <div class="user-badge">
                <div class="circle"></div>
                <span><%= usuarioNome %></span>
            </div>
        <% } %>
    </div>

    <div class="content">
        <h1>Bem-vindo, <%= usuarioNome != null ? usuarioNome : "visitante" %>!</h1>
        <p>Use o menu à esquerda para navegar pelo sistema.</p>
    </div>
</body>
</html>

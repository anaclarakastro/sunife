<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Cadastro - Sistema de Cursos</title>
    <link rel="stylesheet" href="css/login.css">
</head>
<body>
    <div class="login-container">
        <h2>Cadastrar Novo Usuário</h2>
        <form action="CadastroServlet" method="post">
            <input type="text" name="nome" placeholder="Nome completo" required>
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="senha" placeholder="Senha" required>
            <button type="submit">Cadastrar</button>
        </form>

        <p style="margin-top: 10px;">
            Já tem conta? <a href="login.jsp">Fazer login</a>
        </p>

        <% String erro = (String) request.getAttribute("erro");
           if (erro != null) { %>
            <p class="error"><%= erro %></p>
        <% } %>
    </div>
</body>
</html>

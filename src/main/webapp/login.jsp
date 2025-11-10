<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Login | SUNIFE</title>
    <!--<link rel="stylesheet" href="css/login.css">-->
</head>
<body>
    <div class="login-container">
        <h2>Entrar</h2>
        <form action="LoginServlet" method="post">
            <input type="text" name="email" placeholder="Email" required>
            <input type="password" name="senha" placeholder="Senha" required>
            <button type="submit">Login</button>
            
            <p style="margin-top: 10px;">
    Ainda não é cadastrado? <a href="cadastro.jsp">Cadastre-se</a>
</p>
            
        </form>

        <% String erro = (String) request.getAttribute("erro");
           if (erro != null) { %>
            <p class="error"><%= erro %></p>
        <% } %>
    </div>
</body>
</html>

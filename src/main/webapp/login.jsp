<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Entrar | SUNIFE</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<main class="form-panel">
  <span class="kicker">Sua conta</span>
  <h1>Bem-vindo de volta</h1>
  <p class="form-intro">Entre para continuar no SUNIFE.</p>
  <% String erro = (String) request.getAttribute("erro"); if (erro != null) { %>
    <p class="error"><%= erro %></p>
  <% } %>
  <form class="stack-form" action="LoginServlet" method="post">
    <label class="field">E-mail <input type="email" name="email" autocomplete="email" required></label>
    <label class="field">Senha <input type="password" name="senha" autocomplete="current-password" required></label>
    <button type="submit">Entrar</button>
  </form>
  <p class="form-note">Ainda não tem conta? <a href="cadastro.jsp">Crie sua conta</a></p>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>

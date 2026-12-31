<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Criar conta | SUNIFE</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<main class="form-panel">
  <span class="kicker">Primeiro acesso</span>
  <h1>Crie sua conta</h1>
  <p class="form-intro">Preencha seus dados para começar.</p>
  <% String erro = (String) request.getAttribute("erro"); if (erro != null) { %>
    <p class="error"><%= erro %></p>
  <% } %>
  <form class="stack-form" action="CadastroServlet" method="post">
    <label class="field">Nome completo <input type="text" name="nome" autocomplete="name" required></label>
    <label class="field">E-mail <input type="email" name="email" autocomplete="email" required></label>
    <label class="field">Senha <input type="password" name="senha" autocomplete="new-password" required></label>
    <button type="submit">Criar conta</button>
  </form>
  <p class="form-note">Já tem conta? <a href="login.jsp">Entrar</a></p>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>

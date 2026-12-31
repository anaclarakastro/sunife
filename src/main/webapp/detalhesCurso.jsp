<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="Model.Curso" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Detalhes do curso | SUNIFE</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<main class="page-wrap">
  <div class="page-title"><span class="kicker">Catálogo</span><h1>Detalhes do curso</h1></div>
  <section class="panel">
    <% Curso curso = (Curso) request.getAttribute("curso"); if (curso != null) { %>
      <h2><%= curso.getNome() %></h2>
      <p><span class="tag"><%= curso.getTurno() %></span></p>
      <p><%= curso.getDescricao() != null ? curso.getDescricao() : "" %></p>
    <% } else { %><p class="empty-state">Nenhum curso selecionado.</p><% } %>
  </section>
  <div class="actions"><a class="button button-light" href="listarCursosServlet">← Voltar ao catálogo</a></div>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="Model.Curso" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Editar curso | SUNIFE</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<main class="form-panel">
  <span class="kicker">Gestão de cursos</span>
  <h1>Editar curso</h1>
  <% Curso curso = (Curso) request.getAttribute("curso"); if (curso != null) { %>
  <form class="stack-form" action="CursoController" method="post">
    <input type="hidden" name="id" value="<%= curso.getId() %>">
    <label class="field">Nome do curso <input name="nome" value="<%= curso.getNome() %>" required></label>
    <label class="field">Turno
      <select name="turno" required>
        <option value="">Selecione</option>
        <% for (String turno : new String[]{"Matutino", "Vespertino", "Noturno"}) { %>
          <option value="<%= turno %>" <%= turno.equals(curso.getTurno()) ? "selected" : "" %>><%= turno %></option>
        <% } %>
      </select>
    </label>
    <button type="submit">Salvar alterações</button>
  </form>
  <% } else { %><p class="empty-state">Selecione um curso para editar.</p><% } %>
  <p class="form-note"><a href="listarCursosServlet">← Voltar ao catálogo</a></p>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>

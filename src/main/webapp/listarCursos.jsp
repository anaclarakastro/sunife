<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,Model.Curso" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Catálogo de cursos | SUNIFE</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<main class="page-wrap">
  <div class="page-title">
    <span class="kicker">Catálogo SUNIFE</span>
    <h1>Cursos disponíveis</h1>
    <p>Busque por nome ou turno para encontrar seu próximo curso.</p>
  </div>
  <section class="panel">
    <form class="search-form" action="${pageContext.request.contextPath}/listarCursosServlet" method="get" role="search">
      <label class="sr-only" for="busca-catalogo">Buscar cursos</label>
      <input id="busca-catalogo" name="busca" placeholder="Nome ou turno" value="<%= request.getAttribute("busca") != null ? request.getAttribute("busca") : "" %>">
      <button type="submit">Buscar</button>
    </form>
    <div class="table-scroll">
      <table>
        <thead><tr><th>ID</th><th>Curso</th><th>Turno</th></tr></thead>
        <tbody>
        <%
          List<Curso> cursos = (List<Curso>) request.getAttribute("listaCursos");
          if (cursos != null && !cursos.isEmpty()) {
            for (Curso c : cursos) {
        %>
          <tr><td><%= c.getId() %></td><td><strong><%= c.getNome() %></strong></td><td><span class="tag"><%= c.getTurno() %></span></td></tr>
        <% } } else { %>
          <tr><td colspan="3" class="empty-state">Nenhum curso encontrado. Tente outra busca.</td></tr>
        <% } %>
        </tbody>
      </table>
    </div>
  </section>
  <div class="actions"><a class="button button-light" href="index.jsp">← Voltar ao início</a></div>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,Model.Curso" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Cursos | SUNIFE</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<main class="page-wrap">
  <div class="page-title"><span class="kicker">SUNIFE</span><h1>Lista de cursos</h1></div>
  <section class="panel table-scroll">
    <table>
      <thead><tr><th>ID</th><th>Curso</th><th>Turno</th></tr></thead>
      <tbody>
      <% List<Curso> cursos = (List<Curso>) request.getAttribute("cursos");
         if (cursos != null && !cursos.isEmpty()) { for (Curso c : cursos) { %>
        <tr><td><%= c.getId() %></td><td><%= c.getNome() %></td><td><span class="tag"><%= c.getTurno() %></span></td></tr>
      <% } } else { %><tr><td colspan="3">Nenhum curso cadastrado.</td></tr><% } %>
      </tbody>
    </table>
  </section>
  <div class="actions">
    <a class="button button-primary" href="adicionarCurso.jsp">Cadastrar curso</a>
    <a class="button button-light" href="listarCursosServlet">Abrir catálogo</a>
  </div>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>

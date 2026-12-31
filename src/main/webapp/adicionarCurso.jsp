<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Cadastrar curso | SUNIFE</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<main class="form-panel">
  <span class="kicker">Gestão de cursos</span>
  <h1>Cadastrar curso</h1>
  <p class="form-intro">Informe os dados do novo curso.</p>
  <form class="stack-form" action="CursoController" method="post">
    <label class="field">Nome do curso <input name="nome" required></label>
    <label class="field">Carga horária <input type="number" name="carga_horaria" required></label>
    <button type="submit">Salvar</button>
  </form>
  <p class="form-note"><a href="listarCursosServlet">← Voltar ao catálogo</a></p>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>

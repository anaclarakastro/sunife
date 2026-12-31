<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Menu | SUNIFE</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<main class="page-wrap">
  <div class="page-title"><span class="kicker">Área SUNIFE</span><h1>Explore a plataforma</h1></div>
  <section class="panel">
    <h2>Catálogo de cursos</h2>
    <p class="form-intro">Acesse a lista para buscar cursos por nome ou turno.</p>
    <div class="actions"><a class="button button-primary" href="listarCursosServlet">Ver cursos</a></div>
  </section>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>

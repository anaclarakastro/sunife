<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,java.util.Collections,Model.Curso,DAO.CursoDAO,java.net.URLEncoder" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>SUNIFE | Descubra cursos</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<main>
  <section class="hero">
    <div class="hero-inner">
      <div class="hero-copy">
        <span class="eyebrow"><span class="eyebrow-dot"></span> Plataforma de formação</span>
        <h1>Seu próximo curso começa <span>aqui.</span></h1>
        <p>Encontre oportunidades de aprendizado e descubra cursos que combinam com seus objetivos.</p>
        <form class="hero-search" action="${pageContext.request.contextPath}/listarCursosServlet" method="get" role="search">
          <label class="sr-only" for="busca-inicio">Buscar curso por nome ou turno</label>
          <input id="busca-inicio" name="busca" placeholder="Busque por nome ou turno">
          <button class="button button-primary" type="submit">Buscar cursos</button>
        </form>
        <a class="hero-link" href="${pageContext.request.contextPath}/listarCursosServlet">Explorar todos os cursos <span aria-hidden="true">→</span></a>
      </div>
      <div class="hero-art" aria-hidden="true">
        <svg viewBox="0 0 420 320" fill="none" xmlns="http://www.w3.org/2000/svg">
          <defs>
            <linearGradient id="panel" x1="40" y1="30" x2="350" y2="290" gradientUnits="userSpaceOnUse"><stop stop-color="#40356F"/><stop offset="1" stop-color="#211E45"/></linearGradient>
            <linearGradient id="shine" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#C6AEFF"/><stop offset="1" stop-color="#EF9FD0"/></linearGradient>
          </defs>
          <circle cx="224" cy="161" r="132" stroke="#A88AFF" stroke-opacity=".22" stroke-width="1.5"/>
          <circle cx="224" cy="161" r="157" stroke="#A88AFF" stroke-opacity=".12" stroke-width="1.5"/>
          <rect x="46" y="51" width="305" height="218" rx="19" fill="url(#panel)" stroke="#8675C9" stroke-width="1.5"/>
          <path d="M46 87h305" stroke="#8675C9" stroke-opacity=".7"/>
          <circle cx="66" cy="69" r="4" fill="#F29EC9"/><circle cx="80" cy="69" r="4" fill="#B49AFF"/><circle cx="94" cy="69" r="4" fill="#766BB6"/>
          <rect x="68" y="108" width="85" height="137" rx="10" fill="#302957"/>
          <rect x="82" y="124" width="48" height="6" rx="3" fill="#BDA7FF"/>
          <path d="M82 147h54M82 163h42M82 179h49" stroke="#776AAE" stroke-width="5" stroke-linecap="round"/>
          <rect x="169" y="108" width="158" height="63" rx="10" fill="#554386"/>
          <path d="m190 129 17-8 17 8-17 8-17-8Zm6 5v10c7 6 15 6 22 0v-10" stroke="#E7D9FF" stroke-width="2.5" stroke-linejoin="round"/>
          <path d="M237 130h66M237 144h44" stroke="#C7B6FF" stroke-width="5" stroke-linecap="round"/>
          <rect x="169" y="186" width="73" height="59" rx="9" fill="#3E346D"/>
          <rect x="254" y="186" width="73" height="59" rx="9" fill="#3E346D"/>
          <path d="M182 220h45M267 220h45" stroke="#8A78CA" stroke-width="5" stroke-linecap="round"/>
          <rect x="290" y="209" width="103" height="62" rx="13" fill="#E8DDFF"/>
          <path d="m306 240 8 8 15-18" stroke="#6440BE" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/>
          <path d="M339 236h36M339 247h24" stroke="#7656B4" stroke-width="4" stroke-linecap="round"/>
          <path d="m365 41 3 8 8 3-8 3-3 8-3-8-8-3 8-3 3-8Z" fill="#ECA4D4"/>
          <circle cx="31" cy="210" r="5" fill="#BB9BFF"/>
        </svg>
      </div>
    </div>
  </section>
  <section class="section content-width" aria-labelledby="destaques-titulo">
    <div class="section-heading">
      <div><span class="kicker">Catálogo</span><h2 id="destaques-titulo">Explore os cursos</h2></div>
      <a class="text-link" href="${pageContext.request.contextPath}/listarCursosServlet">Ver catálogo completo →</a>
    </div>
    <div class="course-grid">
      <%
        List<Curso> destaques = Collections.emptyList();
        try { destaques = new CursoDAO().listarCursos(null, 0, 3); }
        catch (RuntimeException e) { application.log("Não foi possível carregar os destaques.", e); }
        for (Curso curso : destaques) {
          String termo = URLEncoder.encode(curso.getNome(), "UTF-8");
      %>
      <article class="course-card">
        <div class="card-art" aria-hidden="true"><span class="art-book">▤</span></div>
        <div class="card-body">
          <span class="tag"><%= curso.getTurno() %></span>
          <h3><%= curso.getNome() %></h3>
          <a class="text-link" href="${pageContext.request.contextPath}/listarCursosServlet?busca=<%= termo %>">Ver no catálogo →</a>
        </div>
      </article>
      <% } %>
    </div>
    <% if (destaques.isEmpty()) { %><p class="empty-state">Nenhum curso disponível para destaque no momento.</p><% } %>
  </section>
  <section id="sobre" class="about-section">
    <div class="content-width">
      <span class="kicker">Sobre a plataforma</span>
      <h2>Aprendizado e oportunidades conectados</h2>
      <p>O SUNIFE reúne cursos em um catálogo para facilitar a descoberta de oportunidades de formação e a divulgação de cursos por pequenas empresas.</p>
    </div>
  </section>
</main>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>

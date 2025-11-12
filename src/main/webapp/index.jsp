<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>SUNIFE | Sistema Unificado de Formação e Ensino</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/script.js" defer></script>
</head>
<body>

    <!-- MENU LATERAL -->
    <aside class="menu-lateral">
        <h2 class="logo">SUNIFE</h2>
        <ul>
            <li><a href="index.jsp">🏠 Início</a></li>
            <li><a href="${pageContext.request.contextPath}/listarCursosServlet">📚 Cursos</a></li>
            <li><a href="#">ℹ️ Sobre</a></li>
            <li><a href="#">📞 Contato</a></li>
        </ul>

        <div class="botoes-menu">
            <%
                String usuario = (String) session.getAttribute("usuarioNome");
                if ("admin".equals(usuario)) {
            %>
                <a href="cadastrarCurso.jsp" class="btn-azul">➕ Cadastrar Curso</a>
                <a href="LogoutServlet" class="btn-vermelho">🚪 Sair</a>
            <%
                } else if (usuario != null) {
            %>
                <a href="LogoutServlet" class="btn-vermelho">🚪 Sair</a>
            <%
                } else {
            %>
                <a href="login.jsp" class="btn-azul">🔐 Login</a>
            <%
                }
            %>
        </div>
    </aside>

    <!-- CONTEÚDO PRINCIPAL -->
    <main class="conteudo">

<!-- CARROSSEL -->
<section class="carrossel">
  <div class="slides">
    <div class="slide active">
      <img src="img/banner1.jpg" alt="Banner 1">
    </div>
    <div class="slide">
      <img src="img/banner2.jpg" alt="Banner 2">
    </div>
    <div class="slide">
      <img src="img/banner3.jpg" alt="Banner 3">
    </div>
  </div>

  <!-- Botões de navegação -->
  <button class="seta prev">❮</button>
  <button class="seta next">❯</button>
</section>


        <!-- BARRA DE BUSCA -->
        <section class="busca">
            <form action="listarCursosServlet" method="get">
                <input type="text" name="busca" placeholder="🔍 Buscar curso por nome ou turno...">
                <button type="submit">Buscar</button>
            </form>
        </section>

        <!-- CURSOS DESTAQUE -->
        <section class="destaques">
            <h2>Cursos em Destaque</h2>
            <div class="cards-container">
                <div class="card">
                    <img src="img/ads.jpg" alt="Análise e Desenvolvimento de Sistemas">
                    <h3>Análise e Desenvolvimento de Sistemas</h3>
                    <p>Aprenda programação, banco de dados e inovação em TI.</p>
                    <a href="#" class="btn-detalhes">Saiba mais</a>
                </div>

                <div class="card">
                    <img src="img/direito.jpg" alt="Direito">
                    <h3>Direito</h3>
                    <p>Formação completa para a carreira jurídica e cidadania.</p>
                    <a href="#" class="btn-detalhes">Saiba mais</a>
                </div>

                <div class="card">
                    <img src="img/enfermagem.jpg" alt="Enfermagem">
                    <h3>Enfermagem</h3>
                    <p>Capacitação para cuidar com excelência e empatia.</p>
                    <a href="#" class="btn-detalhes">Saiba mais</a>
                </div>
            </div>
        </section>
    </main>

    <!-- BOLINHA DO USUÁRIO -->
    <%
        if (usuario != null) {
    %>
        <div class="user-bubble">
            <img src="img/user-icon.png" alt="Usuário">
            <span><%= usuario %></span>
        </div>
    <%
        }
    %>

</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Cadastrar Curso</title>
    <link rel="stylesheet" href="css/estilo.css">
</head>
<body>
    <div class="sidebar">
        <h2>📘 Cursos</h2>
        <a href="index.jsp">🏠 Início</a>
        <a href="listarCursos.jsp">📋 Listar Cursos</a>
        <a href="cadastrarCurso.jsp">➕ Cadastrar Curso</a>
    </div>

    <div class="main">
        <h1>Cadastrar Novo Curso</h1>
        <div class="container">
            <form action="CursoController" method="post">
                <label>Nome do Curso:</label><br>
                <input type="text" name="nome" required><br><br>

                <label>Carga Horária:</label><br>
                <input type="number" name="carga_horaria" required><br><br>

                <button type="submit">Salvar</button>
            </form>
        </div>
        <footer>
            &copy; 2025 - SistemaCursos.
        </footer>
    </div>
</body>
</html>

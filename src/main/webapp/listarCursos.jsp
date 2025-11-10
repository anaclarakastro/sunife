<%@ page import="java.util.*, Model.Curso" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Cursos | SUNIFE</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header>
        <h2>Lista de Cursos</h2>
    </header>

    <div class="container">
        <form action="${pageContext.request.contextPath}/listarCursosServlet" method="get">
        
            <input type="text" name="busca" placeholder="🔍 Buscar por nome ou turno..." value="<%= request.getAttribute("busca") %>">
            <button type="submit">Buscar</button>
        </form>

        <table>
            <tr>
                <th>ID</th>
                <th>Nome</th>
                <th>Turno</th>
            </tr>

            <%
                List<Curso> cursos = (List<Curso>) request.getAttribute("listaCursos");
                if (cursos != null && !cursos.isEmpty()) {
                    for (Curso c : cursos) {
            %>
                        <tr>
                            <td><%= c.getId() %></td>
                            <td><%= c.getNome() %></td>
                            <td><%= c.getTurno() %></td>
                        </tr>
            <%
                    }
                } else {
            %>
                    <tr><td colspan="3">Nenhum curso encontrado.</td></tr>
            <%
                }
            %>
        </table>
    </div>

    <footer>
        <a href="index.jsp"><button>← Voltar</button></a>
    </footer>
</body>
</html>

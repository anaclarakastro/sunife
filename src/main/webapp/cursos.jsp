<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, Model.Curso" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Lista de Cursos</title>
    <link rel="stylesheet" href="Estilo/style.css">
</head>
<body>
    <div class="container">
        <h1>📚 Lista de Cursos</h1>

        <%
            List<Curso> cursos = (List<Curso>) request.getAttribute("cursos");
            if (cursos != null && !cursos.isEmpty()) {
        %>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nome</th>
                    <th>Turno</th>
                </tr>
            </thead>
            <tbody>
                <% for (Curso c : cursos) { %>
                    <tr>
                        <td><%= c.getId() %></td>
                        <td><%= c.getNome() %></td>
                        <td><%= c.getTurno() %></td>
                    </tr>
                <% } %>
            </tbody>
        </table>
        <% } else { %>
            <p>Nenhum curso cadastrado.</p>
        <% } %>

        <div class="buttons">
            <a href="adicionarCurso.jsp" class="btn">➕ Adicionar Curso</a>
            <a href="logout" class="btn-danger">🚪 Sair</a>
        </div>

        <footer>
            <p>© 2025 - SUNIFE | Sistema Unificado de Formação e Ensino</p>
        </footer>
    </div>
</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Curso" %>
<!DOCTYPE html>
<html>
<head>
 <meta charset="UTF-8">
 <title>Editar Curso</title>
 <link rel="stylesheet" href="Estilo/style.css">
</head>
<body>
 <h1>Editar Curso</h1>

 <%
   Curso curso = (Curso) request.getAttribute("curso");
 %>

 <form action="CursoController" method="post">
   <input type="hidden" name="id" value="<%= curso.getId() %>">

   <label for="nome">Nome do Curso:</label>
   <input type="text" id="nome" name="nome" value="<%= curso.getNome() %>" required><br><br>

   <label for="turno">Turno:</label>
   <select id="turno" name="turno" required>
     <option value="">Selecione</option>
     <option value="Matutino" <%= "Matutino".equals(curso.getTurno()) ? "selected" : "" %>>Matutino</option>
     <option value="Vespertino" <%= "Vespertino".equals(curso.getTurno()) ? "selected" : "" %>>Vespertino</option>
     <option value="Noturno" <%= "Noturno".equals(curso.getTurno()) ? "selected" : "" %>>Noturno</option>
   </select><br><br>

   <button type="submit">Salvar Alterações</button>
 </form>

 <br><a href="CursoController">← Voltar à Lista</a>
</body>
</html>

package Controller;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import DAO.CursoDAO;
import Model.Curso;

//@WebServlet("/listarCursosServlet")
public class ListarCursosServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String busca = request.getParameter("busca");
        if (busca == null) busca = "";

        CursoDAO dao = new CursoDAO();
        List<Curso> listaCursos = dao.listarCursos(busca, 0, 100);

        request.setAttribute("busca", busca);
        request.setAttribute("listaCursos", listaCursos);

        // Use caminho absoluto dentro do contexto
        RequestDispatcher dispatcher = request.getRequestDispatcher("/listarCursos.jsp");
        dispatcher.forward(request, response);
    }
}

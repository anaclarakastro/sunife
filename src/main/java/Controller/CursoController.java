package Controller;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import DAO.CursoDAO;
import Model.Curso;
import java.util.List;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;

//@WebServlet("/CursoController")
public class CursoController extends HttpServlet {
    private CursoDAO dao = new CursoDAO();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String acao = req.getParameter("acao");

        if ("listar".equals(acao)) {
            listar(req, resp);
        } else if ("excluir".equals(acao)) {
            excluir(req, resp);
        }
    }

    private void listar(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String busca = req.getParameter("busca");
        int pagina = req.getParameter("pagina") != null ? Integer.parseInt(req.getParameter("pagina")) : 1;
        int limit = 5;
        int offset = (pagina - 1) * limit;

        List<Curso> cursos = dao.listarCursos(busca, offset, limit);
        int totalCursos = dao.contarCursos(busca);
        int totalPaginas = (int) Math.ceil((double) totalCursos / limit);

        req.setAttribute("lista", cursos);
        req.setAttribute("busca", busca);
        req.setAttribute("pagina", pagina);
        req.setAttribute("totalPaginas", totalPaginas);

        RequestDispatcher rd = req.getRequestDispatcher("listarCursos.jsp");
        rd.forward(req, resp);
    }

    private void excluir(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        dao.excluirCurso(id);
        resp.sendRedirect("CursoController?acao=listar");
    }
}

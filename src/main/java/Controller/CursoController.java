package Controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import DAO.CursoDAO;
import Model.Curso;
import Model.Usuario;

@WebServlet("/CursoController")
public class CursoController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final int LIMITE = 5;

    private final CursoDAO dao = new CursoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        listar(req, resp);   // qualquer GET lista os cursos
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if ("excluir".equals(req.getParameter("acao"))) {
            excluir(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
        }
    }

    private void listar(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String busca = req.getParameter("busca");
        if (busca == null) busca = "";

        int pagina = lerInteiro(req.getParameter("pagina"), 1);
        if (pagina < 1) pagina = 1;
        int offset = (pagina - 1) * LIMITE;

        List<Curso> cursos = dao.listarCursos(busca, offset, LIMITE);
        int total = dao.contarCursos(busca);
        int totalPaginas = (int) Math.ceil((double) total / LIMITE);

        req.setAttribute("lista", cursos);
        req.setAttribute("busca", busca);
        req.setAttribute("pagina", pagina);
        req.setAttribute("totalPaginas", totalPaginas);

        req.getRequestDispatcher("/listarCursos.jsp").forward(req, resp);
    }

    private void excluir(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        if (!isAdmin(req)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Apenas administradores podem excluir.");
            return;
        }
        int id = lerInteiro(req.getParameter("id"), -1);
        if (id > 0) {
            dao.excluirCurso(id);
        }
        resp.sendRedirect(req.getContextPath() + "/CursoController?acao=listar");
    }

    private boolean isAdmin(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return false;
        Usuario u = (Usuario) session.getAttribute("usuarioLogado");
        return u != null && "admin".equals(u.getTipo());
    }

    private int lerInteiro(String valor, int padrao) {
        try {
            return Integer.parseInt(valor);
        } catch (NumberFormatException e) {
            return padrao;
        }
    }
}
package Controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import DAO.UsuarioDAO;
import Model.Usuario;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email") == null ? "" : request.getParameter("email").trim();
        String senha = request.getParameter("senha") == null ? "" : request.getParameter("senha");

        try {
            Usuario usuario = new UsuarioDAO().autenticar(email, senha);

            if (usuario != null) {
                HttpSession antiga = request.getSession(false);
                if (antiga != null) antiga.invalidate();
                HttpSession session = request.getSession(true);
                session.setAttribute("usuarioLogado", usuario);

                response.sendRedirect(request.getContextPath() + "/index.jsp");
            } else {
                request.setAttribute("erro", "Email ou senha incorretos!");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erro", "Erro no servidor. Tente novamente mais tarde.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}
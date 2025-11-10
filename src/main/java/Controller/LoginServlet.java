package Controller;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import DAO.LoginDAO;
import Model.Usuario;

//@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        // Cria o DAO (essa era a parte que estava faltando)
        LoginDAO dao = new LoginDAO();
        Usuario usuario = dao.validarLogin(email, senha);

        if (usuario != null) {
            HttpSession session = request.getSession();
            session.setAttribute("usuarioLogado", usuario);

            // Verifica se é admin
            if (usuario.getTipo().equals("admin")) {
                response.sendRedirect("index.jsp");
            } else {
                response.sendRedirect("index.jsp");
            }

        } else {
            request.setAttribute("erro", "Email ou senha incorretos!");
            RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            rd.forward(request, response);
        }
    }
}

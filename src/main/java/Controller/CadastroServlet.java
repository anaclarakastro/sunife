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

@WebServlet("/CadastroServlet")
public class CadastroServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nome = limpar(request.getParameter("nome"));
        String email = limpar(request.getParameter("email"));
        String senha = request.getParameter("senha") == null ? "" : request.getParameter("senha");

        if (nome.isEmpty() || email.isEmpty() || senha.isEmpty()) {
            voltarComErro(request, response, "Preencha todos os campos.");
            return;
        }
        if (!email.matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$")) {
            voltarComErro(request, response, "Email inválido.");
            return;
        }
        if (senha.length() < 6) {
            voltarComErro(request, response, "A senha deve ter pelo menos 6 caracteres.");
            return;
        }

        UsuarioDAO dao = new UsuarioDAO();
        try {
            if (dao.emailExiste(email)) {
                voltarComErro(request, response, "Este email já está cadastrado.");
                return;
            }

            Usuario novo = new Usuario();
            novo.setNome(nome);
            novo.setEmail(email);
            novo.setSenha(senha);
            novo.setTipo("usuario");   // ninguém vira admin pelo formulário

            if (!dao.cadastrar(novo)) {
                voltarComErro(request, response, "Não foi possível cadastrar. Tente novamente.");
                return;
            }

            Usuario logado = dao.autenticar(email, senha);
            if (logado == null) {
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                return;
            }

            HttpSession antiga = request.getSession(false);
            if (antiga != null) antiga.invalidate();
            HttpSession session = request.getSession(true);
            session.setAttribute("usuarioLogado", logado);

            response.sendRedirect(request.getContextPath() + "/index.jsp");

        } catch (SQLException e) {
            e.printStackTrace();
            voltarComErro(request, response, "Erro no servidor. Tente novamente mais tarde.");
        }
    }

    private String limpar(String valor) {
        return valor == null ? "" : valor.trim();
    }

    private void voltarComErro(HttpServletRequest request, HttpServletResponse response, String msg)
            throws ServletException, IOException {
        request.setAttribute("erro", msg);
        request.getRequestDispatcher("/cadastro.jsp").forward(request, response);
    }
}
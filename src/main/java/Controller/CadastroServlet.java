package Controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import DAO.CadastrarUsuarioDAO;
import DAO.LoginDAO;
import Model.Usuario;

@WebServlet("/CadastroServlet")
public class CadastroServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Cria o DAO para cadastrar o usuário
        CadastrarUsuarioDAO cadastroDAO = new CadastrarUsuarioDAO();

        // Pega os dados do formulário
        String nome = request.getParameter("nome");
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        // Cria o objeto usuário
        Usuario novoUsuario = new Usuario();
        novoUsuario.setNome(nome);
        novoUsuario.setEmail(email);
        novoUsuario.setSenha(senha);
        novoUsuario.setTipo("usuario"); // padrão, pode ser "admin" em outro caso

        // Tenta cadastrar no banco
        boolean cadastrado = cadastroDAO.cadastrarUsuario(novoUsuario);

        if (cadastrado) {
            // Login automático após o cadastro
            LoginDAO loginDAO = new LoginDAO();
            Usuario usuarioLogado = loginDAO.validarLogin(email, senha);

            if (usuarioLogado != null) {
                HttpSession session = request.getSession();
                session.setAttribute("usuarioNome", usuarioLogado.getNome());
                session.setAttribute("usuarioEmail", usuarioLogado.getEmail());
                session.setAttribute("usuarioTipo", usuarioLogado.getTipo());

                response.sendRedirect("menu.jsp");
            } else {
                // Caso algo dê errado no login automático
                response.sendRedirect("login.jsp?erro=login");
            }

        } else {
            // Caso o cadastro falhe
            response.sendRedirect("cadastro.jsp?erro=cadastro");
        }
    }
}

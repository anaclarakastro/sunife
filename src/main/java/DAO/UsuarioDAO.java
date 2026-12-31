package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import org.mindrot.jbcrypt.BCrypt;

import Model.Usuario;
import Util.DatabaseConnection;

public class UsuarioDAO {

    public boolean cadastrar(Usuario u) throws SQLException {
        String sql = "INSERT INTO usuarios (nome, email, senha, tipo) VALUES (?, ?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, u.getNome());
            stmt.setString(2, u.getEmail());
            stmt.setString(3, BCrypt.hashpw(u.getSenha(), BCrypt.gensalt()));
            stmt.setString(4, u.getTipo());

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean emailExiste(String email) throws SQLException {
        String sql = "SELECT 1 FROM usuarios WHERE email = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, email);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next();
            }
        }
    }

    // Devolve o usuário se email e senha conferem; senão devolve null
    public Usuario autenticar(String email, String senha) throws SQLException {
        String sql = "SELECT id, nome, email, senha, tipo FROM usuarios WHERE email = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, email);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    try {
                        if (BCrypt.checkpw(senha, rs.getString("senha"))) {
                            Usuario u = new Usuario();
                            u.setId(rs.getInt("id"));
                            u.setNome(rs.getString("nome"));
                            u.setEmail(rs.getString("email"));
                            u.setTipo(rs.getString("tipo"));
                            return u;   // o hash da senha não vai para o objeto
                        }
                    } catch (IllegalArgumentException e) {
                        return null;    // senha antiga fora do formato de hash
                    }
                }
            }
        }
        return null;
    }
}
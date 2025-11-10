package DAO;

import java.sql.*;
import Model.Usuario;
import Util.DatabaseConnection;

public class LoginDAO {

    public Usuario validarLogin(String email, String senha) {
        Usuario usuario = null;
        String sql = "SELECT * FROM usuarios WHERE email = ? AND senha = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, email);
            stmt.setString(2, senha);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                usuario = new Usuario();
                usuario.setId(rs.getInt("id"));
                usuario.setNome(rs.getString("nome"));
                usuario.setEmail(rs.getString("email"));
                usuario.setTipo(rs.getString("tipo")); // tipo = "admin" ou "usuario"
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return usuario;
    }
}

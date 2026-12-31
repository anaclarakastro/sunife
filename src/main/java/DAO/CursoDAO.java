package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import Model.Curso;
import Util.DatabaseConnection;

public class CursoDAO {

    private Curso mapear(ResultSet rs) throws SQLException {
        Curso c = new Curso();
        c.setId(rs.getInt("id"));
        c.setNome(rs.getString("nome"));
        c.setTurno(rs.getString("turno"));
        c.setDescricao(rs.getString("descricao"));
        return c;
    }

    // Listagem com busca e paginação
    public List<Curso> listarCursos(String busca, int offset, int limit) {
        List<Curso> lista = new ArrayList<>();
        boolean comBusca = busca != null && !busca.isEmpty();

        String sql = "SELECT id, nome, turno, descricao FROM cursos";
        if (comBusca) {
            sql += " WHERE nome LIKE ? OR turno LIKE ?";
        }
        sql += " ORDER BY id LIMIT ? OFFSET ?";

        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            int i = 1;
            if (comBusca) {
                ps.setString(i++, "%" + busca + "%");
                ps.setString(i++, "%" + busca + "%");
            }
            ps.setInt(i++, limit);
            ps.setInt(i, offset);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapear(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    // Listagem simples (sem busca nem paginação)
    public List<Curso> listarCursos() {
        List<Curso> lista = new ArrayList<>();
        String sql = "SELECT id, nome, turno, descricao FROM cursos ORDER BY id";

        try (Connection con = DatabaseConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                lista.add(mapear(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    // Conta cursos (usado na paginação)
    public int contarCursos(String busca) {
        boolean comBusca = busca != null && !busca.isEmpty();
        String sql = "SELECT COUNT(*) FROM cursos";
        if (comBusca) {
            sql += " WHERE nome LIKE ? OR turno LIKE ?";
        }

        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (comBusca) {
                ps.setString(1, "%" + busca + "%");
                ps.setString(2, "%" + busca + "%");
            }
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Excluir curso
    public void excluirCurso(int id) {
        String sql = "DELETE FROM cursos WHERE id = ?";
        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
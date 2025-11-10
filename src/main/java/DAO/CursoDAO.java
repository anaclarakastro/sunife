package DAO;

import java.sql.*;
import java.util.*;
import Model.Curso;
import Util.DatabaseConnection;

public class CursoDAO {

    // ✅ Método 1 – Listagem com busca e paginação
    public List<Curso> listarCursos(String busca, int offset, int limit) {
        List<Curso> lista = new ArrayList<>();
        String sql = "SELECT * FROM cursos";

        if (busca != null && !busca.isEmpty()) {
            sql += " WHERE nome LIKE ? OR turno LIKE ?";
        }
        sql += " LIMIT ?, ?";

        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            int i = 1;
            if (busca != null && !busca.isEmpty()) {
                ps.setString(i++, "%" + busca + "%");
                ps.setString(i++, "%" + busca + "%");
            }
            ps.setInt(i++, offset);
            ps.setInt(i, limit);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Curso c = new Curso();
                c.setId(rs.getInt("id"));
                c.setNome(rs.getString("nome"));
                c.setTurno(rs.getString("turno"));
                lista.add(c);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }

    // ✅ Método 2 – Listagem simples (sem paginação ou busca)
    public List<Curso> listarCursos() {
        List<Curso> lista = new ArrayList<>();
        String sql = "SELECT * FROM cursos";

        try (Connection con = DatabaseConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                Curso c = new Curso();
                c.setId(rs.getInt("id"));
                c.setNome(rs.getString("nome"));
                c.setTurno(rs.getString("turno"));
                lista.add(c);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }

    // ✅ Método 3 – Contar cursos (usado para paginação)
    public int contarCursos(String busca) {
        String sql = "SELECT COUNT(*) FROM cursos";
        if (busca != null && !busca.isEmpty()) {
            sql += " WHERE nome LIKE ? OR turno LIKE ?";
        }

        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (busca != null && !busca.isEmpty()) {
                ps.setString(1, "%" + busca + "%");
                ps.setString(2, "%" + busca + "%");
            }

            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    // ✅ Método 4 – Excluir curso
    public void excluirCurso(int id) {
        String sql = "DELETE FROM cursos WHERE id=?";
        try (Connection con = DatabaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}

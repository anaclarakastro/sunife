package Controller;

import DAO.CursoDAO;
import Model.Curso;

public class AppTest {
    public static void main(String[] args) {
        CursoDAO cursoDAO = new CursoDAO();
        try {
            for (Curso c : cursoDAO.listarCursos()) {
                System.out.println(c.getNome() + " - " + c.getTurno());
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

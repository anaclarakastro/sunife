package Util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {

    private static final String URL = env("DB_URL",
            "jdbc:mysql://127.0.0.1:3306/sitecursos"
            + "?useUnicode=true&characterEncoding=UTF-8&allowPublicKeyRetrieval=true");
    private static final String USER = env("DB_USER", null);
    private static final String PASSWORD = env("DB_PASSWORD", null);

    private static String env(String nome, String padrao) {
        String valor = System.getenv(nome);
        return (valor != null && !valor.isEmpty()) ? valor : padrao;
    }

    public static Connection getConnection() throws SQLException {
        if (USER == null || PASSWORD == null) {
            throw new SQLException("Variáveis DB_USER e DB_PASSWORD não configuradas.");
        }
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("Driver do MySQL não encontrado em WEB-INF/lib.", e);
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
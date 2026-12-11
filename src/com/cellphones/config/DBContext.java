package com.cellphones.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBContext {

    private static String envOrDefault(String key, String fallback) {
        String val = System.getenv(key);
        return (val != null && !val.trim().isEmpty()) ? val.trim() : fallback;
    }

    private static String buildUrl() {
        String host = envOrDefault("DB_HOST", "localhost");
        String port = envOrDefault("DB_PORT", "3306");
        String dbName = envOrDefault("DB_NAME", "cellphones_db");
        String useSsl = envOrDefault("DB_SSL", "false");
        return "jdbc:mysql://" + host + ":" + port + "/" + dbName
                + "?useUnicode=true&characterEncoding=UTF-8&useSSL=" + useSsl
                + "&allowPublicKeyRetrieval=true&serverTimezone=Asia/Ho_Chi_Minh";
    }

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL JDBC Driver not found", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        String user = envOrDefault("DB_USER", "root");
        String pass = System.getenv("DB_PASSWORD");
        if (pass == null) {
            pass = "";
        }
        return DriverManager.getConnection(buildUrl(), user, pass);
    }
}

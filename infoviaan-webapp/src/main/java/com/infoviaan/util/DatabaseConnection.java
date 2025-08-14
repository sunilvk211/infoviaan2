package com.infoviaan.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.servlet.ServletContext;

public class DatabaseConnection {
    private static String dbURL;
    private static String dbUser;
    private static String dbPassword;
    
    static {
        try {
            Class.forName("org.mariadb.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }
    
    public static void initialize(ServletContext context) {
        dbURL = context.getInitParameter("dbURL");
        dbUser = context.getInitParameter("dbUser");
        dbPassword = context.getInitParameter("dbPassword");
    }
    
    public static Connection getConnection() throws SQLException {
        if (dbURL == null) {
            // Fallback for direct usage without servlet context
            dbURL = "jdbc:mariadb://localhost:3306/infoviaan_db";
            dbUser = "infoviaan";
            dbPassword = "password123";
        }
        return DriverManager.getConnection(dbURL, dbUser, dbPassword);
    }
    
    public static void closeConnection(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
package utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseUtil {
    
    // معلومات الاتصال بقاعدة البيانات
    private static final String URL = "jdbc:mysql://localhost:3306/stages_db";
    private static final String USER = "root";
    private static final String PASSWORD = ""; // ضع كلمة مرور MySQL هنا إذا كانت موجودة
    
    // تحميل Driver عند بدء التطبيق
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("✅ MySQL Driver chargé avec succès");
        } catch (ClassNotFoundException e) {
            System.err.println("❌ Erreur: MySQL Driver introuvable!");
            e.printStackTrace();
        }
    }
    
    // دالة الحصول على الاتصال
    public static Connection getConnection() throws SQLException {
        try {
            Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("✅ Connexion à la base de données réussie");
            return conn;
        } catch (SQLException e) {
            System.err.println("❌ Erreur de connexion à la base de données!");
            throw e;
        }
    }
    
    // دالة لإغلاق الاتصال (اختياري)
    public static void closeConnection(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
                System.out.println("✅ Connexion fermée");
            } catch (SQLException e) {
                System.err.println("❌ Erreur lors de la fermeture de la connexion");
                e.printStackTrace();
            }
        }
    }
    
    // دالة للتحقق من الاتصال (للاختبار)
    public static boolean testConnection() {
        try (Connection conn = getConnection()) {
            return conn != null && !conn.isClosed();
        } catch (SQLException e) {
            System.err.println("❌ Test de connexion échoué: " + e.getMessage());
            return false;
        }
    }
}
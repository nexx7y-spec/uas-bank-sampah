import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.swing.JOptionPane;

public class koneksi {
    private Connection konek;

    public Connection getConnection() {
        try {
            konek = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/uas_bank_sampah?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC","root","");
            System.out.println("Koneksi Berhasil");
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, "Koneksi Gagal: " + e.getMessage());
        }
        return konek;
    }

    public static void main(String[] args) {
        new koneksi().getConnection();
    }
}
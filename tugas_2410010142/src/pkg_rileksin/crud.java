
package pkg_rileksin;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import javax.swing.JOptionPane;

public class crud {

    private Connection koneksi;
    private String user = "root";
    private String pass = "";
    private String database =
        "jdbc:mysql://localhost:3306/rileksin?useSSL=false&serverTimezone=Asia/Jakarta";

    // MATERI: Koneksi database JDBC
    public crud() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            koneksi = DriverManager.getConnection(
                database, user, pass
            );

            System.out.println("Database berhasil dihubungkan!");

        } catch (ClassNotFoundException | SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }

    // MATERI: Pengecekan koneksi
    public boolean cekKoneksi() {
        try {
            return koneksi != null && !koneksi.isClosed();
        } catch (SQLException e) {
            return false;
        }
    }

    // MATERI: INSERT menggunakan PreparedStatement
    public void simpanBreathing(
        String title,
        String description,
        String technique,
        int inhale,
        int hold,
        int exhale,
        int rounds,
        String imageUrl,
        int active
    ) {
        String SQL = "INSERT INTO breathing_exercise "
            + "(title, description, technique, inhale_duration, "
            + "hold_duration, exhale_duration, total_rounds, "
            + "image_url, is_active) "
            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (PreparedStatement perintah =
                koneksi.prepareStatement(SQL)) {

            perintah.setString(1, title);
            perintah.setString(2, description);
            perintah.setString(3, technique);
            perintah.setInt(4, inhale);
            perintah.setInt(5, hold);
            perintah.setInt(6, exhale);
            perintah.setInt(7, rounds);
            perintah.setString(8, imageUrl);
            perintah.setInt(9, active);

            perintah.executeUpdate();

            JOptionPane.showMessageDialog(null,
                "Data breathing berhasil disimpan!");

        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }

    // MATERI: INSERT menggunakan Statement
    public void simpanBreathingStatement(
        String title,
        String description,
        String technique,
        int inhale,
        int hold,
        int exhale,
        int rounds,
        String imageUrl,
        int active
    ) {
        String SQL = "INSERT INTO breathing_exercise "
            + "(title, description, technique, inhale_duration, "
            + "hold_duration, exhale_duration, total_rounds, "
            + "image_url, is_active) VALUES ('"
            + title.replace("'", "''") + "', '"
            + description.replace("'", "''") + "', '"
            + technique.replace("'", "''") + "', "
            + inhale + ", " + hold + ", " + exhale + ", "
            + rounds + ", '"
            + imageUrl.replace("'", "''") + "', "
            + active + ")";

        try (Statement perintah = koneksi.createStatement()) {
            perintah.executeUpdate(SQL);

            JOptionPane.showMessageDialog(null,
                "Data berhasil disimpan menggunakan Statement!");

        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }

// MATERI: Alias PreparedStatement dari CRUD
public void simpanBreathingPreparedStatement(
    String title,
    String description,
    String technique,
    int inhale,
    int hold,
    int exhale,
    int rounds,
    String imageUrl,
    int active
) {
    try {
        String sql = "INSERT INTO breathing_exercise "
                + "(title, description, technique, inhale_duration, "
                + "hold_duration, exhale_duration, total_rounds, "
                + "image_url, is_active) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        PreparedStatement ps = koneksi.prepareStatement(sql);

        ps.setString(1, title);
        ps.setString(2, description);
        ps.setString(3, technique);
        ps.setInt(4, inhale);
        ps.setInt(5, hold);
        ps.setInt(6, exhale);
        ps.setInt(7, rounds);
        ps.setString(8, imageUrl);
        ps.setInt(9, active);

        ps.executeUpdate();

        JOptionPane.showMessageDialog(null, "Data berhasil disimpan");

    } catch (SQLException e) {
        JOptionPane.showMessageDialog(null, e.getMessage());
    }
}

    // MATERI: Alias Statement dari CRUD
    public void simpanBreathingStatementCRUD(
        String title, String description, String technique,
        int inhale, int hold, int exhale, int rounds,
        String imageUrl, int active
    ) {
        simpanBreathingStatement(title, description, technique,
            inhale, hold, exhale, rounds, imageUrl, active);
    }

    // MATERI: SELECT menggunakan ResultSet
    public void tampilBreathing() {
        String SQL = "SELECT * FROM breathing_exercise";

        try (Statement perintah = koneksi.createStatement();
             ResultSet hasil = perintah.executeQuery(SQL)) {

            System.out.println("===== DATA BREATHING EXERCISE =====");

            while (hasil.next()) {
                System.out.println("ID          : "
                    + hasil.getInt("id"));
                System.out.println("Title       : "
                    + hasil.getString("title"));
                System.out.println("Description : "
                    + hasil.getString("description"));
                System.out.println("Technique   : "
                    + hasil.getString("technique"));
                System.out.println("Inhale      : "
                    + hasil.getInt("inhale_duration"));
                System.out.println("Hold        : "
                    + hasil.getInt("hold_duration"));
                System.out.println("Exhale      : "
                    + hasil.getInt("exhale_duration"));
                System.out.println("Rounds      : "
                    + hasil.getInt("total_rounds"));
                System.out.println("Image URL   : "
                    + hasil.getString("image_url"));
                System.out.println("Active      : "
                    + hasil.getInt("is_active"));
                System.out.println("----------------------------------");
            }

        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }

    // MATERI: UPDATE menggunakan PreparedStatement
    public void ubahBreathing(
        int id,
        String title,
        String description,
        String technique,
        int inhale,
        int hold,
        int exhale,
        int rounds,
        String imageUrl,
        int active
    ) {
        String SQL = "UPDATE breathing_exercise SET "
            + "title=?, description=?, technique=?, "
            + "inhale_duration=?, hold_duration=?, "
            + "exhale_duration=?, total_rounds=?, "
            + "image_url=?, is_active=? WHERE id=?";

        try (PreparedStatement perintah =
                koneksi.prepareStatement(SQL)) {

            perintah.setString(1, title);
            perintah.setString(2, description);
            perintah.setString(3, technique);
            perintah.setInt(4, inhale);
            perintah.setInt(5, hold);
            perintah.setInt(6, exhale);
            perintah.setInt(7, rounds);
            perintah.setString(8, imageUrl);
            perintah.setInt(9, active);
            perintah.setInt(10, id);

            int jumlah = perintah.executeUpdate();

            if (jumlah > 0) {
                JOptionPane.showMessageDialog(null,
                    "Data berhasil diubah!");
            } else {
                JOptionPane.showMessageDialog(null,
                    "Data tidak ditemukan!");
            }

        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }

    // MATERI: DELETE menggunakan PreparedStatement
    public void deleteBreathing(int id) {
        String SQL = "DELETE FROM breathing_exercise WHERE id=?";

        try (PreparedStatement perintah =
                koneksi.prepareStatement(SQL)) {

            perintah.setInt(1, id);

            int jumlah = perintah.executeUpdate();

            if (jumlah > 0) {
                JOptionPane.showMessageDialog(null,
                    "Data berhasil dihapus!");
            } else {
                JOptionPane.showMessageDialog(null,
                    "Data tidak ditemukan!");
            }

        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }

    // Menutup koneksi
    public void tutupKoneksi() {
        try {
            if (koneksi != null && !koneksi.isClosed()) {
                koneksi.close();
            }
        } catch (SQLException e) {
            JOptionPane.showMessageDialog(null, e.getMessage());
        }
    }
}

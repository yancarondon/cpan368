package dao;

import model.Registration;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class RegisterDAO {

    private String jdbcURL = "jdbc:mysql://localhost:3306/cpan368";
    private String jdbcUsername = "yancarondon_cpan368";
    private String jdbcPassword = "class123";

    private static final String INSERT_SQL =
            "INSERT INTO registration (username, password, mobile, email) VALUES (?, ?, ?, ?)";

    private static final String SELECT_SQL =
            "SELECT username, mobile, email FROM registration";

    protected Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    public void insertRegistration(Registration reg) {
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(INSERT_SQL)) {

            ps.setString(1, reg.getUsername());
            ps.setString(2, reg.getPassword());
            ps.setString(3, reg.getMobile());
            ps.setString(4, reg.getEmail());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public ResultSet selectAllUsers() {
        ResultSet rs = null;

        try {
            Connection conn = getConnection();
            PreparedStatement ps = conn.prepareStatement(SELECT_SQL);
            rs = ps.executeQuery();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rs;
    }
}

package com.cinema.DAO;

import com.cinema.Model.Staff;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class StaffDAO extends DAO {
    public StaffDAO() { super(); }

    public Staff login(String username, String password) {
        String sql = "SELECT * FROM tblStaff WHERE username=? AND password=?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Staff s = new Staff();
                    s.setId(rs.getInt("id"));
                    s.setName(rs.getString("name"));
                    s.setUsername(rs.getString("username"));
                    s.setEmail(rs.getString("email"));
                    s.setPhone(rs.getString("phone"));
                    return s;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return null;
    }
}



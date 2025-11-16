package com.cinema.DAO;

import com.cinema.Model.LoyaltyCard;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class LoyaltyCardDAO extends DAO {
    public LoyaltyCardDAO() { super(); }

    public LoyaltyCard validateDiscount(String cardCode) {
        String sql = "SELECT * FROM tblLoyaltyCard WHERE code = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, cardCode);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    LoyaltyCard c = new LoyaltyCard();
                    c.setId(rs.getInt("id"));
                    c.setCode(rs.getString("code"));
                    c.setPoints(rs.getInt("points"));
                    c.setTier(rs.getString("tier"));
                    return c;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return null;
    }

    public boolean updatePoint(String cardCode, double totalAmount) {
        String sqlSelect = "SELECT points, tier FROM tblLoyaltyCard WHERE code = ?";
        String sqlUpdate = "UPDATE tblLoyaltyCard SET points = ?, tier = ? WHERE code = ?";

        try(PreparedStatement psSelect = con.prepareStatement(sqlSelect)) {
            psSelect.setString(1, cardCode);
            try (ResultSet rs = psSelect.executeQuery()) {
                if (rs.next()) {
                    int currentPoints = rs.getInt("points");
                    String currentTier = rs.getString("tier");

                    int pointsToAdd = (int)(totalAmount / 1000);
                    int newPoints = currentPoints + pointsToAdd;

                    String newTier;
                    if (newPoints >= 5_000_000) {
                        newTier = "Diamond";
                    } else if (newPoints >= 3_000_000) {
                        newTier = "Platinum";
                    } else if (newPoints >= 1_000_000) {
                        newTier = "Gold";
                    } else {
                        newTier = "Silver";
                    }

                    if(!newTier.equals(currentTier) || newPoints != currentPoints) {
                        try (PreparedStatement psUpdate = con.prepareStatement(sqlUpdate)) {
                            psUpdate.setInt(1, newPoints);
                            psUpdate.setString(2, newTier);
                            psUpdate.setString(3, cardCode);
                            psUpdate.executeUpdate();
                        }
                    }
                    return true;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return false;
    }
}



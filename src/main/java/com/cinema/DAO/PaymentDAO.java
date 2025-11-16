package com.cinema.DAO;

import com.cinema.Model.Payment;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;

public class PaymentDAO extends DAO {
    public PaymentDAO() { super(); }

    public boolean validatePayment(Payment paymentDetails) {
        // Simplified: assume payment always valid if amount > 0
        return paymentDetails != null && paymentDetails.getAmount() > 0;
    }

    public boolean createPayment(Payment payment) {
        String sql = "INSERT INTO tblPayment(amount, paymentMethod, transaction, paymentDate, status) VALUES(?,?,?,?,?)";
        try (PreparedStatement ps = con.prepareStatement(sql, java.sql.Statement.RETURN_GENERATED_KEYS)) {
            ps.setDouble(1, payment.getAmount());
            ps.setString(2, payment.getPaymentMethod());
            ps.setString(3, payment.getTransaction());
            ps.setTimestamp(4, Timestamp.valueOf(payment.getPaymentDate()));
            ps.setString(5, payment.getStatus());
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    payment.setId(rs.getInt(1));
                    return true;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return false;
    }
}



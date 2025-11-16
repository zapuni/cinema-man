package com.cinema.DAO;

import com.cinema.Model.Invoice;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Date;

public class InvoiceDAO extends DAO {
    public InvoiceDAO() { super(); }

    public boolean createInvoice(Invoice invoice) {
        String sql = "INSERT INTO tblInvoice(paymentDetails, issueDate, totalAmount) VALUES(?,?,?)";
        try (PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, invoice.getPaymentDetails());
            ps.setDate(2, Date.valueOf(invoice.getIssueDate()));
            ps.setDouble(3, invoice.getTotalAmount());
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    invoice.setId(rs.getInt(1));
                    return true;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return false;
    }
}



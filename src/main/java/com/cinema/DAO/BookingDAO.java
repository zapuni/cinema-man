package com.cinema.DAO;

import com.cinema.Model.Booking;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;

public class BookingDAO extends DAO {
    public BookingDAO() { super(); }

    public boolean createBooking(Booking booking) {
        String sql = "INSERT INTO tblBooking(bookingTime, status, discountApplied, totalAmount, tblStaffid, tblCustomerid, tblInvoiceid, tblPaymentid) VALUES(?,?,?,?,?,?,?,?)";
        try (PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setTimestamp(1, Timestamp.valueOf(booking.getBookingTime()));
            ps.setString(2, booking.getStatus());
            ps.setDouble(3, booking.getDiscountApplied());
            ps.setDouble(4, booking.getTotalAmount());
            
            // Set NULL for foreign keys if object is null
            if (booking.getSaler() != null) {
                ps.setInt(5, booking.getSaler().getId());
            } else {
                ps.setNull(5, java.sql.Types.INTEGER);
            }
            
            if (booking.getCus() != null) {
                ps.setInt(6, booking.getCus().getId());
            } else {
                ps.setNull(6, java.sql.Types.INTEGER);
            }
            
            if (booking.getInv() != null) {
                ps.setInt(7, booking.getInv().getId());
            } else {
                ps.setNull(7, java.sql.Types.INTEGER);
            }
            
            if (booking.getPay() != null) {
                ps.setInt(8, booking.getPay().getId());
            } else {
                ps.setNull(8, java.sql.Types.INTEGER);
            }
            
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    booking.setId(rs.getInt(1));
                    return true;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return false;
    }
}



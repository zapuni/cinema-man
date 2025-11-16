package com.cinema.DAO;

import com.cinema.Model.Ticket;
import com.cinema.Model.Seat;
import com.cinema.Model.Showtime;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.List;

public class TicketDAO extends DAO {
    public TicketDAO() { super(); }

    public boolean createTickets(List<Ticket> tickets) {
        String sql = "INSERT INTO tblTicket(price, tblSeatid, tblShowtimeid) VALUES(?,?,?)";
        try (PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            for (Ticket t : tickets) {
                ps.setDouble(1, t.getPrice());
                ps.setInt(2, t.getSeat().getId());
                ps.setInt(3, t.getSt().getId());
                ps.addBatch();
            }
            int[] res = ps.executeBatch();
            
            // Get generated IDs
            try (ResultSet rs = ps.getGeneratedKeys()) {
                int index = 0;
                while (rs.next() && index < tickets.size()) {
                    tickets.get(index).setId(rs.getInt(1));
                    index++;
                }
            }
            return res.length == tickets.size();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }
}



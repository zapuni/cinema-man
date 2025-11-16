package com.cinema.DAO;

import com.cinema.Model.Seat;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SeatDAO extends DAO {
    public SeatDAO() { super(); }

    public List<Seat> getSeatForShowtime(int showtimeId) {
        List<Seat> list = new ArrayList<>();
        String sql = "SELECT s.id, s.`row`, s.number, s.type, s.tblTheaterid, ssp.status, ssp.price FROM tblSeat s " +
                "JOIN tblShowtime st ON st.tblTheaterid = s.tblTheaterid " +
                "JOIN tblShowtimeSeatPrice ssp ON ssp.tblSeatid = s.id AND ssp.tblShowtimeid = st.id " +
                "WHERE st.id = ? ORDER BY s.`row`, s.number";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Seat s = new Seat();
                    s.setId(rs.getInt("id"));
                    s.setRow(rs.getString("row"));
                    s.setNumber(rs.getInt("number"));
                    s.setType(rs.getString("type"));
                    s.setStatus(rs.getString("status"));
                    s.setPrice(rs.getDouble("price"));
                    list.add(s);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return list;
    }

    public boolean updateStatusToSelected(int showtimeId, int seatId) {
        String sql = "UPDATE tblShowtimeSeatPrice SET status='selected', lockedUntil = NOW() + INTERVAL 2 MINUTE WHERE tblShowtimeid=? AND tblSeatid=?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            ps.setInt(2, seatId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { throw new RuntimeException(e); }
    }

    public boolean updateStatusToSold(int showtimeId, int seatId) {
        String sql = "UPDATE tblShowtimeSeatPrice SET status='sold', lockedUntil = NULL WHERE tblShowtimeid=? AND tblSeatid=? AND status='selected'";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, showtimeId);
            ps.setInt(2, seatId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { throw new RuntimeException(e); }
    }


    public int releaseExpiredSeats() {
        String sql = "UPDATE tblShowtimeSeatPrice SET status='available', lockedUntil = NULL WHERE status='selected' AND lockedUntil < NOW()";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            return ps.executeUpdate();
        } catch (SQLException e) { 
            throw new RuntimeException(e); 
        }
    }
}



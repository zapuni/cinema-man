package com.cinema.DAO;

import com.cinema.Model.Movie;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class MovieDAO extends DAO {
    public MovieDAO() {
        super();
    }

    // For management staff: get ALL movies regardless of status
    public List<Movie> getAllMovies() {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM tblMovie ORDER BY releaseDate DESC";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return list;
    }

    // For customers: get only NOW SHOWING movies
    public List<Movie> getNowShowingMovies() {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM tblMovie WHERE status = 'Now Showing' ORDER BY releaseDate DESC";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return list;
    }

    public boolean saveMovie(Movie m) {
        String sql = "INSERT INTO tblMovie(title, genre, duration, rating, director, actors, releaseDate, ageLimit, poster, status, description) VALUES(?,?,?,?,?,?,?,?,?,?,?)";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, m.getTitle());
            ps.setString(2, m.getGenre());
            ps.setInt(3, m.getDuration());
            ps.setString(4, m.getRating());
            ps.setString(5, m.getDirector());
            ps.setString(6, m.getActors());
            ps.setTimestamp(7, Timestamp.valueOf(m.getReleaseDate()));
            ps.setString(8, m.getAgeLimit());
            ps.setString(9, m.getPoster());
            ps.setString(10, m.getStatus());
            ps.setString(11, m.getDescription());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    private Movie mapRow(ResultSet rs) throws SQLException {
        Movie m = new Movie();
        m.setId(rs.getInt("id"));
        m.setTitle(rs.getString("title"));
        m.setGenre(rs.getString("genre"));
        m.setDuration(rs.getInt("duration"));
        m.setRating(rs.getString("rating"));
        m.setDirector(rs.getString("director"));
        m.setActors(rs.getString("actors"));
        Timestamp ts = rs.getTimestamp("releaseDate");
        if (ts != null) m.setReleaseDate(ts.toLocalDateTime());
        m.setAgeLimit(rs.getString("ageLimit"));
        m.setPoster(rs.getString("poster"));
        m.setStatus(rs.getString("status"));
        m.setDescription(rs.getString("description"));
        return m;
    }
}



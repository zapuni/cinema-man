package com.cinema.Controller;

import com.cinema.DAO.ShowtimeDAO;
import com.cinema.Model.Movie;
import com.cinema.Model.Showtime;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ShowtimeCtl", urlPatterns = {"/showtimes"})
public class   ShowtimeCtl extends HttpServlet {
    private final ShowtimeDAO dao = new ShowtimeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int movieId = Integer.parseInt(req.getParameter("movieId"));
        HttpSession session = req.getSession();
        
        // Lấy listMovie từ Session
        @SuppressWarnings("unchecked")
        List<Movie> listMovie = (List<Movie>) session.getAttribute("listMovie");
        
        // Tìm Movie được chọn bằng cách so sánh id
        Movie selectedMovie = null;
        if (listMovie != null) {
            for (Movie m : listMovie) {
                if (m.getId() == movieId) {
                    selectedMovie = m;
                    break;
                }
            }
        }
        
        // Lấy danh sách showtimes cho movie
        List<Showtime> list = dao.getShowtimesForMovie(movieId);
        
        // Lưu selectedMovie và listShowtime vào Session
        session.setAttribute("selectedMovie", selectedMovie);
        session.setAttribute("listShowtime", list);
        
        // Set attributes để hiển thị trên JSP
        req.setAttribute("selectedMovie", selectedMovie);
        req.setAttribute("listShowtime", list);
        
        req.getRequestDispatcher("/customer/ShowtimeSelScr.jsp").forward(req, resp);
    }
}



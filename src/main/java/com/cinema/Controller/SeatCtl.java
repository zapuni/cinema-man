package com.cinema.Controller;

import com.cinema.DAO.SeatDAO;
import com.cinema.Model.Movie;
import com.cinema.Model.Seat;
import com.cinema.Model.Showtime;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.Timer;
import java.util.TimerTask;

@WebServlet(name = "ShowtimeSeatCtl", urlPatterns = {"/seats"})
public class SeatCtl extends HttpServlet {
    private final SeatDAO dao = new SeatDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int showtimeId = Integer.parseInt(req.getParameter("showtimeId"));
        HttpSession session = req.getSession();
        
        // Lấy listShowtime từ Session
        @SuppressWarnings("unchecked")
        List<Showtime> listShowtime = (List<Showtime>) session.getAttribute("listShowtime");
        
        // Tìm Showtime được chọn bằng cách so sánh id
        Showtime selectedShowtime = null;
        if (listShowtime != null) {
            for (Showtime st : listShowtime) {
                if (st.getId() == showtimeId) {
                    selectedShowtime = st;
                    break;
                }
            }
        }
        
        // Lấy selectedMovie từ Session
        Movie selectedMovie = (Movie) session.getAttribute("selectedMovie");
        
        // Lấy danh sách seats cho showtime
        List<Seat> list = dao.getSeatForShowtime(showtimeId);
        
        // Lưu selectedShowtime vào Session
        session.setAttribute("selectedShowtime", selectedShowtime);
        
        // Set attributes để hiển thị trên JSP
        req.setAttribute("selectedMovie", selectedMovie);
        req.setAttribute("selectedShowtime", selectedShowtime);
        req.setAttribute("listSeat", list);
        
        req.getRequestDispatcher("/customer/SeatSelScr.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Get selected seats
        String[] seatIds = req.getParameterValues("seatId");
        int showtimeId = Integer.parseInt(req.getParameter("showtimeId"));
        
        if (seatIds != null) {
            // Update status to 'selected' for all selected seats
            for (String sid : seatIds) {
                int seatId = Integer.parseInt(sid);
                dao.updateStatusToSelected(showtimeId, seatId);
            }
        }
        
        // Forward to confirmation with GET method (to show confirmation page)
        req.getRequestDispatcher("/confirm").forward(req, resp);
    }
}



package com.cinema.Controller;

import com.cinema.DAO.TicketDAO;
import com.cinema.DAO.SeatDAO;
import com.cinema.Model.Movie;
import com.cinema.Model.Ticket;
import com.cinema.Model.Seat;
import com.cinema.Model.Showtime;
import com.cinema.Model.Payment;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "TicketCtl", urlPatterns = {"/ticket"})
public class TicketCtl extends HttpServlet {
    private final TicketDAO ticketDAO = new TicketDAO();
    private final SeatDAO seatDAO = new SeatDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        
        // Get data from PaymentCtl
        Payment payment = (Payment) req.getAttribute("payment");
        
        // Lấy selectedMovie và selectedShowtime từ Session
        Movie selectedMovie = (Movie) session.getAttribute("selectedMovie");
        Showtime selectedShowtime = (Showtime) session.getAttribute("selectedShowtime");
        
        String[] seatIds = req.getParameterValues("seatId");
        double totalAmount = Double.parseDouble(req.getParameter("amount"));
        
        // Calculate price per seat
        double pricePerSeat = seatIds != null && seatIds.length > 0 ? totalAmount / seatIds.length : totalAmount;
        
        List<Ticket> tickets = new ArrayList<>();
        List<String> seatLabels = new ArrayList<>();
        StringBuilder seatSummary = new StringBuilder();
        
        // Build ticket list
        if (seatIds != null && seatIds.length > 0) {
            for (int i = 0; i < seatIds.length; i++) {
                String sid = seatIds[i];
                Seat s = new Seat();
                s.setId(Integer.parseInt(sid));
                Ticket t = new Ticket();
                t.setSeat(s);
                t.setSt(selectedShowtime);
                t.setPrice(pricePerSeat);
                tickets.add(t);
                
                // Build seat summary and labels
                String label = req.getParameter("seatLabel_" + sid);
                seatLabels.add(label);
                if (i > 0) seatSummary.append(", ");
                seatSummary.append(label);
            }
        }
        
        // Create all tickets at once using createTickets
        boolean success = ticketDAO.createTickets(tickets);
        
        if (!success) {
            req.setAttribute("error", "Failed to create tickets");
            req.getRequestDispatcher("/customer/PaymentScr.jsp").forward(req, resp);
            return;
        }
        
        // Update seat status to sold and generate ticket IDs
        LocalDate now = LocalDate.now();
        String dateStr = now.format(DateTimeFormatter.ofPattern("yyyy-MM-dd"));
        List<String> ticketIdList = new ArrayList<>();

        for (Ticket t : tickets) {
            // Update seat status to sold
            seatDAO.updateStatusToSold(selectedShowtime.getId(), t.getSeat().getId());
            // Generate ticket ID for each ticket
            String ticketIdStr = String.format("%s-%06d", dateStr, t.getId());
            ticketIdList.add(ticketIdStr);
        }
        
        // Lưu ticket info vào Session
        session.setAttribute("ticketIdList", ticketIdList);
        session.setAttribute("seatLabels", seatLabels);
        session.setAttribute("pricePerSeat", pricePerSeat);
        session.setAttribute("payment", payment);
        
        // Forward data to ETicketScr
        req.setAttribute("ticketIdList", ticketIdList);
        req.setAttribute("seatLabels", seatLabels);
        req.setAttribute("selectedMovie", selectedMovie);
        req.setAttribute("selectedShowtime", selectedShowtime);
        req.setAttribute("selectedSeatSummary", seatIds != null && seatIds.length == 1 ? ("1 seat selected: " + seatSummary) : (seatIds != null ? (seatIds.length + " seats selected: " + seatSummary) : "0 seat selected"));
        req.setAttribute("totalAmount", (int)totalAmount);
        req.setAttribute("pricePerSeat", (int)pricePerSeat);
        req.setAttribute("tickets", tickets);
        req.setAttribute("payment", payment);
        
        req.getRequestDispatcher("/customer/ETicketScr.jsp").forward(req, resp);
    }
}



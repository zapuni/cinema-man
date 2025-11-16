package com.cinema.Controller;

import com.cinema.DAO.PaymentDAO;
import com.cinema.DAO.BookingDAO;
import com.cinema.Model.Movie;
import com.cinema.Model.Payment;
import com.cinema.Model.Booking;
import com.cinema.Model.Showtime;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDateTime;

@WebServlet(name = "PaymentCtl", urlPatterns = {"/payment"})
public class PaymentCtl extends HttpServlet {
    private final PaymentDAO paymentDAO = new PaymentDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        String action = req.getParameter("action");
        
        if ("showPayment".equals(action)) {
            // Lấy selectedMovie và selectedShowtime từ Session
            Movie selectedMovie = (Movie) session.getAttribute("selectedMovie");
            Showtime selectedShowtime = (Showtime) session.getAttribute("selectedShowtime");
            
            // Set movie and showtime để hiển thị
            req.setAttribute("selectedMovie", selectedMovie);
            req.setAttribute("selectedShowtime", selectedShowtime);
            
            // Forward seat and price info
            String[] seatIds = req.getParameterValues("seatId");
            StringBuilder seatSummary = new StringBuilder();
            if (seatIds != null && seatIds.length > 0) {
                for (int i = 0; i < seatIds.length; i++) {
                    String sid = seatIds[i];
                    String label = req.getParameter("seatLabel_" + sid);
                    if (i > 0) seatSummary.append(", ");
                    seatSummary.append(label);
                }
            }
            req.setAttribute("selectedSeatSummary", seatIds != null && seatIds.length == 1 ? ("1 seat selected: " + seatSummary) : (seatIds != null ? (seatIds.length + " seats selected: " + seatSummary) : "0 seat selected"));
            req.setAttribute("totalAmount", req.getParameter("amount"));
            
            req.getRequestDispatcher("/customer/PaymentScr.jsp").forward(req, resp);
        } else {
            // Process payment
            double amount = Double.parseDouble(req.getParameter("amount"));
            String method = req.getParameter("paymentMethod");
            double discountAmount = 0;
            try {
                discountAmount = Double.parseDouble(req.getParameter("discountAmount"));
            } catch (Exception ignored) {}

            Payment p = new Payment();
            p.setAmount(amount);
            p.setPaymentMethod(method);
            p.setTransaction("TXN-" + System.currentTimeMillis());
            p.setPaymentDate(LocalDateTime.now());
            p.setStatus("completed");

            // Validate payment (giả lập thanh toán bên thứ 3)
            if (!paymentDAO.validatePayment(p)) {
                req.setAttribute("error", "Invalid payment");
                req.getRequestDispatcher("/customer/PaymentScr.jsp").forward(req, resp);
                return;
            }
            
            // Create payment
            boolean success = paymentDAO.createPayment(p);
            if (!success) {
                req.setAttribute("error", "Failed to create payment");
                req.getRequestDispatcher("/customer/PaymentScr.jsp").forward(req, resp);
                return;
            } else {
                req.setAttribute("payment", p);
                req.getRequestDispatcher("/ticket").forward(req, resp);
            }
        }
    }
}



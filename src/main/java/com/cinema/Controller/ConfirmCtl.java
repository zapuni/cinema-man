package com.cinema.Controller;

import com.cinema.DAO.LoyaltyCardDAO;
import com.cinema.Model.LoyaltyCard;
import com.cinema.Model.Movie;
import com.cinema.Model.Showtime;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "ConfirmCtl", urlPatterns = {"/confirm", "/confirm/submit"})
public class ConfirmCtl extends HttpServlet {
    private final LoyaltyCardDAO cardDAO = new LoyaltyCardDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        
        // Lấy selectedMovie và selectedShowtime từ Session
        Movie selectedMovie = (Movie) session.getAttribute("selectedMovie");
        Showtime selectedShowtime = (Showtime) session.getAttribute("selectedShowtime");
        
        // Initialize with seat data if available (first time entry from seat selection)
        String[] seatIds = req.getParameterValues("seatId");
        double ticketPrice = 0;
        StringBuilder seatSummary = new StringBuilder();
        if (seatIds != null && seatIds.length > 0) {
            for (int i = 0; i < seatIds.length; i++) {
                String sid = seatIds[i];
                String label = req.getParameter("seatLabel_" + sid);
                String priceStr = req.getParameter("seatPrice_" + sid);
                if (label == null) label = "Seat" + sid;
                double p = 0;
                try { p = Double.parseDouble(priceStr); } catch (Exception ignored) {}
                ticketPrice += p;
                if (i > 0) seatSummary.append(", ");
                seatSummary.append(label);
            }
        }
        if (seatSummary.length() == 0) seatSummary.append("(no seat)");
        double vat = ticketPrice * 0.10;
        double total = ticketPrice + vat;
        
        // Lưu thông tin seats vào Session
        session.setAttribute("selectedSeatIds", seatIds);
        session.setAttribute("ticketPrice", ticketPrice);
        
        req.setAttribute("selectedSeatSummary", seatIds != null && seatIds.length == 1 ? ("1 seat selected: " + seatSummary) : (seatIds != null ? (seatIds.length + " seats selected: " + seatSummary) : "0 seat selected"));
        req.setAttribute("ticketPrice", (int)ticketPrice);
        req.setAttribute("vatAmount", (int)vat);
        req.setAttribute("discountAmount", 0);
        req.setAttribute("totalAmount", (int)total);
        
        // Set movie and showtime từ Session
        req.setAttribute("selectedMovie", selectedMovie);
        req.setAttribute("selectedShowtime", selectedShowtime);
        
        req.getRequestDispatcher("/customer/ConfirmationScr.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/confirm":
                doGet(req, resp);
                break;
            case "/confirm/submit":
                HttpSession session = req.getSession();

                // Lấy selectedMovie và selectedShowtime từ Session
                Movie selectedMovie = (Movie) session.getAttribute("selectedMovie");
                Showtime selectedShowtime = (Showtime) session.getAttribute("selectedShowtime");

                String code = req.getParameter("cardCode");
                LoyaltyCard card = null;
                if (code != null && !code.isEmpty()) {
                    card = cardDAO.validateDiscount(code);
                }

                // Build selected seat summary and price (from posted data without requery)
                String[] seatIds = req.getParameterValues("seatId");
                double ticketPrice = 0;
                StringBuilder seatSummary = new StringBuilder();
                if (seatIds != null && seatIds.length > 0) {
                    for (int i = 0; i < seatIds.length; i++) {
                        String sid = seatIds[i];
                        String label = req.getParameter("seatLabel_" + sid);
                        String priceStr = req.getParameter("seatPrice_" + sid);
                        if (label == null) {
                            // fallback to data attributes mapping if provided differently
                            label = "Seat" + sid;
                        }
                        double p = 0;
                        try { p = Double.parseDouble(priceStr); } catch (Exception ignored) {}
                        ticketPrice += p;
                        if (i > 0) seatSummary.append(", ");
                        seatSummary.append(label);
                    }
                }
                if (seatSummary.length() == 0) seatSummary.append("(no seat)");
                double vat = ticketPrice * 0.10;
                double discount = 0;
                double discountPercent = 0;
                if (card != null) {
                    // Map by totalSpent when available; fallback by tier
                    double spent = 0;
                    try { spent = Double.parseDouble(req.getParameter("totalSpent")); } catch(Exception ignored) {}
                    double ratio = 0;
                    if (spent > 5000000) ratio = 0.20;
                    else if (spent > 2000000) ratio = 0.15;
                    else if (spent > 1000000) ratio = 0.10;
                    else if (spent > 500000) ratio = 0.05;

                    double percent = spent > 0 ? ratio :
                            ("Diamond".equalsIgnoreCase(card.getTier()) ? 0.20 :
                                    "Platinum".equalsIgnoreCase(card.getTier()) ? 0.15 :
                                            "Gold".equalsIgnoreCase(card.getTier()) ? 0.10 : 0.05);
                    discount = ticketPrice * percent;
                    discountPercent = percent * 100;
                }
                double total = ticketPrice + vat - discount;
                boolean hasUpdate = cardDAO.updatePoint(code, total);

                // Lưu card và discount vào Session
                session.setAttribute("loyaltyCard", card);
                session.setAttribute("discountAmount", discount);

                req.setAttribute("card", card);
                req.setAttribute("discountPercent", (int)discountPercent);
                req.setAttribute("selectedSeatSummary", seatIds != null && seatIds.length == 1 ? ("1 seat selected: " + seatSummary) : (seatIds != null ? (seatIds.length + " seats selected: " + seatSummary) : "0 seat selected"));
                req.setAttribute("ticketPrice", (int)ticketPrice);
                req.setAttribute("vatAmount", (int)vat);
                req.setAttribute("discountAmount", (int)discount);
                req.setAttribute("totalAmount", (int)total);

                // Set movie and showtime từ Session
                req.setAttribute("selectedMovie", selectedMovie);
                req.setAttribute("selectedShowtime", selectedShowtime);

                req.getRequestDispatcher("/customer/ConfirmationScr.jsp").forward(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
                break;
        }
    }
}



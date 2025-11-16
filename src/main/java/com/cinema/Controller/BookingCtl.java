package com.cinema.Controller;

import com.cinema.DAO.BookingDAO;
import com.cinema.Model.Booking;
import com.cinema.Model.Invoice;
import com.cinema.Model.Payment;
import com.cinema.Model.Staff;
import com.cinema.Model.Customer;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDateTime;

@WebServlet(name = "BookingCtl", urlPatterns = {"/booking"})
public class BookingCtl extends HttpServlet {
    private final BookingDAO dao = new BookingDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        double total = Double.parseDouble(req.getParameter("totalAmount"));
        Booking booking = new Booking();
        booking.setBookingTime(LocalDateTime.now());
        booking.setStatus("confirmed");
        booking.setDiscountApplied(0);
        booking.setTotalAmount(total);
        Payment p = (Payment) req.getAttribute("payment");
        booking.setPay(p);
        Invoice inv = new Invoice();
        inv.setId(0); // will be created later
        booking.setInv(inv);
        booking.setSaler(null);
        booking.setCus(null);
        boolean success = dao.createBooking(booking);
        if (!success) {
            req.setAttribute("error", "Failed to create booking");
            req.getRequestDispatcher("/customer/PaymentScr.jsp").forward(req, resp);
            return;
        }
        req.setAttribute("booking", booking);
        req.getRequestDispatcher("/ticket").forward(req, resp);
    }
}



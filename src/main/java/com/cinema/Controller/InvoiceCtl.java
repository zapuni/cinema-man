package com.cinema.Controller;

import com.cinema.DAO.InvoiceDAO;
import com.cinema.Model.Invoice;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet(name = "InvoiceCtl", urlPatterns = {"/invoice"})
public class InvoiceCtl extends HttpServlet {
    private final InvoiceDAO dao = new InvoiceDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        double total = Double.parseDouble(req.getParameter("totalAmount"));
        Invoice inv = new Invoice();
        inv.setIssueDate(LocalDate.now());
        inv.setPaymentDetails("Paid");
        inv.setTotalAmount(total);
        boolean success = dao.createInvoice(inv);

        if (success) {
            req.setAttribute("invoice", inv);
            req.getRequestDispatcher("/customer/ETicketScr.jsp").forward(req, resp);
        } else {
            req.setAttribute("error", "Failed to create invoice");
            req.getRequestDispatcher("/customer/PaymentScr.jsp").forward(req, resp);
        }
    }
}



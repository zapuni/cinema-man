package com.cinema.Controller;

import com.cinema.DAO.CustomerDAO;
import com.cinema.Model.Customer;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(urlPatterns = {"/customer", "/customer/home", "/customer/login", "/customer/register", "/customer/", "/customer/logout", "/customer/login-submit", "/customer/register-submit"})
public class CustomerCtl extends HttpServlet {
    private CustomerDAO dao;

    @Override
    public void init() {
        dao = new CustomerDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/customer/login":
                forward(req, resp, "/auth/customer/LoginScr.jsp");
                break;
            case "/customer/register":
                forward(req, resp, "/auth/customer/RegisterScr.jsp");
                break;
            case "/customer/logout":
                HttpSession session = req.getSession(false);
                if (session != null) session.invalidate();
                resp.sendRedirect(req.getContextPath() + "/customer/login");
                break;
            case "/customer/home":
                forward(req, resp, "/customer/HomeScr.jsp");
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/customer/register-submit":
                handleRegister(req, resp);
                break;
            case "/customer/login-submit":
                handleLogin(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void handleRegister(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Customer c = new Customer();
        c.setName(req.getParameter("name"));
        c.setPhone(req.getParameter("phone"));
        c.setEmail(req.getParameter("email"));
        c.setPassword(req.getParameter("password"));
        boolean ok = dao.register(c);
        if (ok) {
            req.setAttribute("message", "Registration successful. Please login.");
            forward(req, resp, "/auth/customer/LoginScr.jsp");
        } else {
            req.setAttribute("error", "Registration failed");
            forward(req, resp, "/auth/customer/RegisterScr.jsp");
        }
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String phone = req.getParameter("phone");
        String password = req.getParameter("password");
        Customer c = dao.login(phone, password);
        if (c != null) {
            HttpSession session = req.getSession();
            session.setAttribute("customer", c);
            resp.sendRedirect(req.getContextPath() + "/customer/HomeScr.jsp");
        } else {
            req.setAttribute("error", "Invalid credentials");
            forward(req, resp, "/auth/customer/LoginScr.jsp");
        }
    }

    private void forward(HttpServletRequest req, HttpServletResponse resp, String path) throws ServletException, IOException {
        RequestDispatcher rd = req.getRequestDispatcher(path);
        rd.forward(req, resp);
    }
}



package com.cinema.Controller;

import com.cinema.DAO.StaffDAO;
import com.cinema.Model.Staff;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(urlPatterns = {"/staff/login", "/staff/logout", "/staff/login-submit"})
public class StaffCtl extends HttpServlet {
    private StaffDAO dao;

    @Override
    public void init() { dao = new StaffDAO(); }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/staff/login":
                forward(req, resp, "/auth/staff/LoginScr.jsp");
                break;
            case "/staff/logout":
                HttpSession session = req.getSession(false);
                if (session != null) session.invalidate();
                resp.sendRedirect(req.getContextPath() + "/staff/login");
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/staff/login-submit".equals(path)) {
            String username = req.getParameter("username");
            String password = req.getParameter("password");
            Staff s = dao.login(username, password);
            if (s != null) {
                HttpSession session = req.getSession();
                session.setAttribute("staff", s);
                resp.sendRedirect(req.getContextPath() + "/management/ManagementDashboardScr.jsp");
            } else {
                req.setAttribute("error", "Invalid credentials");
                forward(req, resp, "/auth/staff/LoginScr.jsp");
            }
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void forward(HttpServletRequest req, HttpServletResponse resp, String path) throws ServletException, IOException {
        RequestDispatcher rd = req.getRequestDispatcher(path);
        rd.forward(req, resp);
    }
}


